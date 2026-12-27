-- A held place becomes free at expiry, even before the cleanup job runs.
CREATE VIEW SlotUsage AS
SELECT s.slot_id, s.maximum_capacity,
       SUM(CASE WHEN r.status = 'held' AND r.expires_at > CURRENT_TIMESTAMP
                THEN r.reserved_capacity ELSE 0 END) AS reserved_capacity,
       SUM(CASE WHEN r.status = 'confirmed'
                THEN r.reserved_capacity ELSE 0 END) AS confirmed_capacity
FROM DeliverySlot AS s
LEFT JOIN SlotReservation AS r ON s.slot_id = r.slot_id
GROUP BY s.slot_id, s.maximum_capacity;
