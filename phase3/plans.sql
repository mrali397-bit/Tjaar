-- mujtaba / Q03 access path. Same projection and predicate in both plans.
SELECT 'ix_cart_added' AS experiment;
EXPLAIN ANALYZE
SELECT cart_id, SUM(quantity) AS units FROM CartItem IGNORE INDEX (ix_cart_added)
WHERE added_at >= '2026-12-08 09:15' AND added_at < '2026-12-08 09:25' GROUP BY cart_id;
EXPLAIN ANALYZE
SELECT cart_id, SUM(quantity) AS units FROM CartItem
WHERE added_at >= '2026-12-08 09:15' AND added_at < '2026-12-08 09:25' GROUP BY cart_id;

-- aniq / Q06 access path. Same projection and predicate in both plans.
SELECT 'ix_movement_reference' AS experiment;
EXPLAIN ANALYZE
SELECT batch_id, movement_type FROM InventoryMovement IGNORE INDEX (ix_movement_reference)
WHERE reference = 'TJ-7012' AND movement_type IN ('hold','sale');
EXPLAIN ANALYZE
SELECT batch_id, movement_type FROM InventoryMovement
WHERE reference = 'TJ-7012' AND movement_type IN ('hold','sale');

-- salman / Q09 access path. Same projection and predicate in both plans.
SELECT 'ix_slot_start' AS experiment;
EXPLAIN ANALYZE
SELECT coverage_id, maximum_capacity FROM DeliverySlot IGNORE INDEX (ix_slot_start)
WHERE starts_at >= '2026-12-09' AND starts_at < '2026-12-10';
EXPLAIN ANALYZE
SELECT coverage_id, maximum_capacity FROM DeliverySlot
WHERE starts_at >= '2026-12-09' AND starts_at < '2026-12-10';

-- sheharyar / Q12 access path. Same projection and predicate in both plans.
SELECT 'ix_shipment_status_due' AS experiment;
EXPLAIN ANALYZE
SELECT order_id, estimated_delivery_at FROM Shipment IGNORE INDEX (ix_shipment_status_due)
WHERE shipment_status = 'partial' AND estimated_delivery_at >= '2026-12-09'
  AND estimated_delivery_at < '2026-12-10';
EXPLAIN ANALYZE
SELECT order_id, estimated_delivery_at FROM Shipment
WHERE shipment_status = 'partial' AND estimated_delivery_at >= '2026-12-09'
  AND estimated_delivery_at < '2026-12-10';

-- ali / Q15 access path. Same projection and predicate in both plans.
SELECT 'ix_payment_result_time' AS experiment;
EXPLAIN ANALYZE
SELECT payment_id, occurred_at FROM PaymentTransaction IGNORE INDEX (ix_payment_result_time)
WHERE result = 'failed' AND occurred_at >= '2026-12-08' AND occurred_at < '2026-12-09';
EXPLAIN ANALYZE
SELECT payment_id, occurred_at FROM PaymentTransaction
WHERE result = 'failed' AND occurred_at >= '2026-12-08' AND occurred_at < '2026-12-09';
