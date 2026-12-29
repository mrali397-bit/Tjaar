-- A closed slot can still explain a past shipment. Spare capacity is not a new offer.
CREATE VIEW ConfirmedRoutes AS
SELECT r.checkout_id, s.slot_id, w.warehouse_id, w.name AS depot,
       c.zone_id, r.reserved_capacity AS booked, s.status AS slot_status,
       u.maximum_capacity - u.confirmed_capacity - u.reserved_capacity AS unused
FROM SlotReservation r JOIN DeliverySlot s ON s.slot_id = r.slot_id
JOIN WarehouseCoverage c ON c.coverage_id = s.coverage_id
JOIN Warehouse w ON w.warehouse_id = c.warehouse_id
JOIN SlotUsage u ON u.slot_id = s.slot_id
WHERE r.status = 'confirmed';

CREATE INDEX ix_slot_start ON DeliverySlot(starts_at, coverage_id, maximum_capacity);

DELIMITER $$
CREATE PROCEDURE ShowRoutes(IN p_checkout INT)
READS SQL DATA
BEGIN
    SELECT checkout_id, zone_id, slot_id, depot, booked, unused, slot_status
    FROM ConfirmedRoutes WHERE checkout_id = p_checkout ORDER BY slot_id;
END$$

CREATE TRIGGER protect_slot_capacity BEFORE UPDATE ON DeliverySlot
FOR EACH ROW
BEGIN
    DECLARE v_used BIGINT;
    IF NEW.maximum_capacity < OLD.maximum_capacity THEN
        SELECT COALESCE(SUM(reserved_capacity),0) INTO v_used
        FROM SlotReservation
        WHERE slot_id = OLD.slot_id AND (status = 'confirmed'
            OR (status = 'held' AND expires_at > CURRENT_TIMESTAMP)) FOR UPDATE;
        IF NEW.maximum_capacity < v_used THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Capacity below existing bookings';
        END IF;
    END IF;
END$$
DELIMITER ;
