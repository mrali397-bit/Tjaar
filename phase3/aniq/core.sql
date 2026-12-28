-- Grain is one committed batch per checkout. No live expiry filter on past dispatches.
CREATE VIEW CommittedStock AS
SELECT r.checkout_id, r.reservation_id, b.batch_id, w.warehouse_id,
       w.item_id, r.reserved_quantity AS units, b.physical_quantity AS on_hand_now
FROM InventoryReservation r JOIN InventoryBatch b ON b.batch_id = r.batch_id
JOIN WarehouseInventory w ON w.inventory_id = b.inventory_id
WHERE r.status = 'committed';

CREATE INDEX ix_movement_reference ON InventoryMovement(reference, movement_type, batch_id);

DELIMITER $$
CREATE PROCEDURE ShowStock(IN p_checkout INT)
READS SQL DATA
BEGIN
    SELECT c.checkout_id, i.sku, h.name AS depot, c.batch_id, c.units,
           SUM(c.units) OVER (PARTITION BY c.item_id) AS committed_per_sku, c.on_hand_now
    FROM CommittedStock c JOIN Warehouse h ON h.warehouse_id = c.warehouse_id
    JOIN SellableItem i ON i.item_id = c.item_id
    WHERE c.checkout_id = p_checkout
    ORDER BY c.item_id, c.batch_id;
END$$

CREATE TRIGGER protect_batch_holds BEFORE UPDATE ON InventoryBatch
FOR EACH ROW
BEGIN
    IF NEW.reserved_quantity > OLD.reserved_quantity AND
       (NEW.status <> 'available' OR NEW.expiration_date <= CURRENT_DATE) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot add holds to unavailable stock';
    END IF;
END$$

-- Owns its transaction. Supply a distinct movement ID, just like the Phase 2 ledger.
CREATE PROCEDURE AdjustStock(IN p_batch INT, IN p_delta INT, IN p_event INT, IN p_reason VARCHAR(255))
MODIFIES SQL DATA
BEGIN
    DECLARE v_free INT DEFAULT NULL;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT physical_quantity - reserved_quantity INTO v_free
    FROM InventoryBatch WHERE batch_id = p_batch FOR UPDATE;
    IF v_free IS NULL OR p_delta IS NULL OR p_delta = 0 OR v_free + p_delta < 0
       OR p_reason IS NULL OR TRIM(p_reason) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid adjustment or insufficient free units';
    END IF;
    UPDATE InventoryBatch SET physical_quantity = physical_quantity + p_delta
    WHERE batch_id = p_batch;
    INSERT INTO InventoryMovement
        (movement_id, batch_id, movement_type, physical_quantity_change,
         reserved_quantity_change, reason, occurred_at)
    VALUES (p_event, p_batch, 'adjustment', p_delta, 0, p_reason, CURRENT_TIMESTAMP);
    COMMIT;
END$$
DELIMITER ;
