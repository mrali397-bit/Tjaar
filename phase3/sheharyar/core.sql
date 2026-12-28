-- Order-level fulfilment: a line split across shipments is counted only once.
CREATE VIEW OrderFulfilment AS
SELECT o.order_id, o.tracking_number, o.order_status, o.delivery_total,
       COALESCE(i.ordered_units, 0) AS ordered_units,
       COALESCE(i.goods_total, 0) AS goods_total,
       COALESCE(s.shipments, 0) AS shipments,
       COALESCE(s.shipment_fees, 0) AS shipment_fees,
       COALESCE(si.allocated_units, 0) AS allocated_units,
       COALESCE(si.delivered_units, 0) AS delivered_units,
       COALESCE(si.cancelled_units, 0) AS cancelled_units,
       COALESCE(i.ordered_units, 0) - COALESCE(si.delivered_units, 0)
           - COALESCE(si.cancelled_units, 0) AS unfulfilled_units,
       s.latest_eta, s.last_delivered_at
FROM SalesOrder o
LEFT JOIN (
    SELECT order_id, SUM(ordered_quantity) AS ordered_units,
           SUM(ordered_quantity * unit_price_snapshot - allocated_discount) AS goods_total
    FROM OrderItem
    GROUP BY order_id
) i ON i.order_id = o.order_id
LEFT JOIN (
    SELECT order_id, COUNT(*) AS shipments, SUM(allocated_delivery_fee) AS shipment_fees,
           MAX(estimated_delivery_at) AS latest_eta, MAX(delivered_at) AS last_delivered_at
    FROM Shipment
    GROUP BY order_id
) s ON s.order_id = o.order_id
LEFT JOIN (
    SELECT s.order_id, SUM(si.allocated_quantity) AS allocated_units,
           SUM(si.delivered_quantity) AS delivered_units,
           SUM(si.cancelled_quantity) AS cancelled_units
    FROM Shipment s
    JOIN ShipmentItem si ON si.shipment_id = s.shipment_id
    GROUP BY s.order_id
) si ON si.order_id = o.order_id;

-- Speeds up status and due-date filters for dispatch and delivery reports.
CREATE INDEX ix_shipment_status_due ON Shipment(shipment_status, estimated_delivery_at, order_id);

DELIMITER $$
CREATE PROCEDURE ShowFulfilment(IN p_order INT)
READS SQL DATA
BEGIN
    SELECT f.order_id, f.tracking_number, f.order_status, f.ordered_units,
           f.allocated_units, f.delivered_units, f.cancelled_units, f.unfulfilled_units,
           f.shipments, f.shipment_fees, f.delivery_total,
           f.shipment_fees - f.delivery_total AS fee_gap,
           ROUND(100 * f.delivered_units / NULLIF(f.ordered_units, 0), 1) AS delivered_pct
    FROM OrderFulfilment f
    WHERE f.order_id = p_order;
END$$

-- Shipment items must belong to the shipment's order and checkout.
CREATE TRIGGER check_shipment_item BEFORE INSERT ON ShipmentItem
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Shipment s
        JOIN SalesOrder o ON o.order_id = s.order_id
        JOIN OrderItem i ON i.order_item_id = NEW.order_item_id AND i.order_id = s.order_id
        JOIN InventoryReservation r ON r.reservation_id = NEW.reservation_id
        WHERE s.shipment_id = NEW.shipment_id
          AND r.checkout_id = o.checkout_id
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Shipment item must match the shipment order and checkout';
    END IF;
    IF NEW.allocated_quantity + (
        SELECT COALESCE(SUM(x.allocated_quantity), 0)
        FROM ShipmentItem x
        WHERE x.order_item_id = NEW.order_item_id
    ) > (
        SELECT ordered_quantity FROM OrderItem WHERE order_item_id = NEW.order_item_id
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Allocated units exceed the ordered quantity';
    END IF;
END$$

-- Keep shipment item links fixed and do not over-allocate an order line on update.
CREATE TRIGGER protect_shipment_item BEFORE UPDATE ON ShipmentItem
FOR EACH ROW
BEGIN
    IF NEW.shipment_id <> OLD.shipment_id OR NEW.order_item_id <> OLD.order_item_id
       OR NEW.reservation_id <> OLD.reservation_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Shipment item links cannot be reassigned';
    END IF;
    IF NEW.allocated_quantity <> OLD.allocated_quantity AND NEW.allocated_quantity + (
        SELECT COALESCE(SUM(x.allocated_quantity), 0)
        FROM ShipmentItem x
        WHERE x.order_item_id = NEW.order_item_id AND x.shipment_item_id <> NEW.shipment_item_id
    ) > (
        SELECT ordered_quantity FROM OrderItem WHERE order_item_id = NEW.order_item_id
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Allocated units exceed the ordered quantity';
    END IF;
END$$

-- Shipment status can only move forward, with the matching timestamps.
CREATE TRIGGER guard_shipment_status BEFORE UPDATE ON Shipment
FOR EACH ROW
BEGIN
    IF NEW.shipment_status IN ('delivered', 'partial')
       AND (NEW.dispatched_at IS NULL OR NEW.delivered_at IS NULL) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Delivered shipments need dispatch and delivery times';
    END IF;
    IF NEW.shipment_status = 'dispatched' AND NEW.dispatched_at IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Dispatched shipments need a dispatch time';
    END IF;
    IF NEW.shipment_status <> OLD.shipment_status THEN
        IF OLD.shipment_status IN ('delivered', 'partial', 'cancelled') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Closed shipments cannot change status';
        END IF;
        IF OLD.shipment_status = 'planned' AND NEW.shipment_status IN ('delivered', 'partial') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Shipment must be dispatched before delivery';
        END IF;
    END IF;
END$$

-- Delivers every uncancelled unit, closes the active assignment and updates the order.
CREATE PROCEDURE DeliverShipment(IN p_shipment INT, IN p_actor INT, IN p_reason VARCHAR(255))
MODIFIES SQL DATA
BEGIN
    DECLARE v_ship_status VARCHAR(32) DEFAULT NULL;
    DECLARE v_order_id INT DEFAULT NULL;
    DECLARE v_order_status VARCHAR(32) DEFAULT NULL;
    DECLARE v_cancelled INT DEFAULT NULL;
    DECLARE v_new_status VARCHAR(32) DEFAULT NULL;
    DECLARE v_open INT DEFAULT 0;
    DECLARE v_ordered INT DEFAULT 0;
    DECLARE v_delivered INT DEFAULT 0;
    DECLARE v_total_cancelled INT DEFAULT 0;
    DECLARE v_new_order_status VARCHAR(32) DEFAULT NULL;
    DECLARE v_assignment INT DEFAULT NULL;
    DECLARE v_history INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT s.shipment_status, s.order_id, o.order_status
      INTO v_ship_status, v_order_id, v_order_status
    FROM Shipment s
    JOIN SalesOrder o ON o.order_id = s.order_id
    WHERE s.shipment_id = p_shipment
    FOR UPDATE;

    IF v_ship_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Shipment not found';
    END IF;
    IF v_ship_status <> 'dispatched' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only dispatched shipments can be delivered';
    END IF;
    IF p_reason IS NULL OR TRIM(p_reason) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Delivery reason is required';
    END IF;
    IF p_actor IS NULL OR NOT EXISTS (SELECT 1 FROM Account WHERE account_id = p_actor) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Delivery needs a valid account';
    END IF;

    SELECT SUM(cancelled_quantity) INTO v_cancelled
    FROM ShipmentItem WHERE shipment_id = p_shipment;
    IF v_cancelled IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Shipment has no items';
    END IF;
    SET v_new_status = IF(v_cancelled > 0, 'partial', 'delivered');

    UPDATE ShipmentItem
    SET delivered_quantity = allocated_quantity - cancelled_quantity
    WHERE shipment_id = p_shipment;

    UPDATE Shipment
    SET shipment_status = v_new_status, delivered_at = CURRENT_TIMESTAMP
    WHERE shipment_id = p_shipment;

    SELECT COALESCE(MAX(history_id), 0) + 1 INTO v_history FROM ShipmentStatusHistory;
    INSERT INTO ShipmentStatusHistory
        (history_id, shipment_id, previous_status, new_status, changed_by, reason, changed_at)
    VALUES
        (v_history, p_shipment, v_ship_status, v_new_status, p_actor, p_reason, CURRENT_TIMESTAMP);

    SELECT assignment_id INTO v_assignment
    FROM DeliveryAssignment
    WHERE shipment_id = p_shipment AND assignment_status = 'active'
    LIMIT 1
    FOR UPDATE;
    IF v_assignment IS NOT NULL THEN
        UPDATE DeliveryAssignment
        SET assignment_status = 'completed', ended_at = CURRENT_TIMESTAMP
        WHERE assignment_id = v_assignment;

        SELECT COALESCE(MAX(history_id), 0) + 1 INTO v_history FROM AssignmentHistory;
        INSERT INTO AssignmentHistory
            (history_id, assignment_id, previous_status, new_status, reason, changed_at)
        VALUES
            (v_history, v_assignment, 'active', 'completed', p_reason, CURRENT_TIMESTAMP);
    END IF;

    SELECT COUNT(*) INTO v_open
    FROM Shipment
    WHERE order_id = v_order_id AND shipment_id <> p_shipment
      AND shipment_status NOT IN ('delivered', 'partial', 'cancelled');

    IF v_open = 0 THEN
        SELECT ordered_units, delivered_units, cancelled_units
          INTO v_ordered, v_delivered, v_total_cancelled
        FROM OrderFulfilment WHERE order_id = v_order_id;

        SET v_new_order_status = CASE
            WHEN v_delivered = 0 AND v_total_cancelled > 0 THEN 'cancelled'
            WHEN v_delivered < v_ordered THEN 'partial'
            ELSE 'delivered'
        END;

        IF v_new_order_status <> v_order_status THEN
            UPDATE SalesOrder SET order_status = v_new_order_status
            WHERE order_id = v_order_id;

            SELECT COALESCE(MAX(history_id), 0) + 1 INTO v_history FROM OrderStatusHistory;
            INSERT INTO OrderStatusHistory
                (history_id, order_id, previous_status, new_status, changed_by, reason, changed_at)
            VALUES
                (v_history, v_order_id, v_order_status, v_new_order_status, p_actor,
                 p_reason, CURRENT_TIMESTAMP);
        END IF;
    END IF;

    COMMIT;
END$$
DELIMITER ;
