-- A line can be split across shipments. Sum purchased quantities only once.
CREATE VIEW OrderTotals AS
SELECT o.order_id, o.tracking_number,
       SUM(i.ordered_quantity * i.unit_price_snapshot) AS subtotal,
       SUM(i.allocated_discount) AS discount_total, o.delivery_total,
       SUM(i.ordered_quantity * i.unit_price_snapshot - i.allocated_discount)
           + o.delivery_total AS grand_total
FROM SalesOrder AS o
JOIN OrderItem AS i ON i.order_id = o.order_id
GROUP BY o.order_id, o.tracking_number, o.delivery_total;
