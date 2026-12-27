-- A cancelled line has a direct target. A return identifies its original shipment.
CREATE VIEW RefundTargets AS
SELECT f.refund_item_id, f.refund_id, f.return_item_id,
       COALESCE(f.order_item_id, s.order_item_id) AS order_item_id,
       f.refunded_quantity, f.refund_amount
FROM RefundItem AS f
LEFT JOIN ReturnItem AS r ON r.return_item_id = f.return_item_id
LEFT JOIN ShipmentItem AS s ON s.shipment_item_id = r.shipment_item_id;
