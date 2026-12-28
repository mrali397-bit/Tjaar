-- Q10. Which orders were supplied from more than one warehouse?
SELECT f.order_id, f.tracking_number, f.ordered_units, f.shipments,
       COUNT(DISTINCT w.warehouse_id) AS warehouses,
       GROUP_CONCAT(DISTINCT w.name ORDER BY w.warehouse_id SEPARATOR ' + ') AS depots,
       SUM(si.allocated_quantity) AS allocated_units,
       f.shipment_fees, f.delivery_total
FROM OrderFulfilment f
JOIN Shipment s ON s.order_id = f.order_id
JOIN ShipmentItem si ON si.shipment_id = s.shipment_id
JOIN InventoryReservation r ON r.reservation_id = si.reservation_id
JOIN InventoryBatch b ON b.batch_id = r.batch_id
JOIN WarehouseInventory wi ON wi.inventory_id = b.inventory_id
JOIN Warehouse w ON w.warehouse_id = wi.warehouse_id
GROUP BY f.order_id, f.tracking_number, f.ordered_units, f.shipments,
         f.shipment_fees, f.delivery_total
HAVING COUNT(DISTINCT w.warehouse_id) > 1
ORDER BY f.order_id;

-- Q11. Which delivered shipments due on 9 December took longer than the day's average?
SELECT t.shipment_id, t.order_id, t.tracking_number, t.trip_minutes,
       t.early_minutes, t.trip_rank
FROM (
    SELECT s.shipment_id, s.order_id, s.tracking_number,
           TIMESTAMPDIFF(MINUTE, s.dispatched_at, s.delivered_at) AS trip_minutes,
           TIMESTAMPDIFF(MINUTE, s.delivered_at, s.estimated_delivery_at) AS early_minutes,
           DENSE_RANK() OVER (
               ORDER BY TIMESTAMPDIFF(MINUTE, s.dispatched_at, s.delivered_at) DESC
           ) AS trip_rank
    FROM Shipment s
    WHERE s.shipment_status = 'delivered'
      AND s.estimated_delivery_at >= '2026-12-09'
      AND s.estimated_delivery_at < '2026-12-10'
) t
WHERE t.trip_minutes > (
    SELECT AVG(TIMESTAMPDIFF(MINUTE, d.dispatched_at, d.delivered_at))
    FROM Shipment d
    WHERE d.shipment_status = 'delivered'
      AND d.estimated_delivery_at >= '2026-12-09'
      AND d.estimated_delivery_at < '2026-12-10'
)
ORDER BY t.trip_rank, t.shipment_id;

-- Q12. Which order lines were split across shipments or closed with cancelled units?
SELECT i.order_item_id, i.order_id, o.tracking_number, i.product_name_snapshot,
       i.ordered_quantity, COUNT(*) AS shipment_lines,
       SUM(si.allocated_quantity) AS allocated_units,
       SUM(si.delivered_quantity) AS delivered_units,
       SUM(si.cancelled_quantity) AS cancelled_units,
       GROUP_CONCAT(CONCAT(s.tracking_number, ': ',
                    si.delivered_quantity, ' of ', si.allocated_quantity, ' delivered',
                    IF(si.cancelled_quantity > 0,
                       CONCAT(', ', si.cancelled_quantity, ' cancelled'), '')
                    ) ORDER BY s.shipment_id SEPARATOR ' | ') AS shipment_outcome,
       i.ordered_quantity - SUM(si.delivered_quantity)
           - SUM(si.cancelled_quantity) AS unfulfilled_units
FROM OrderItem i
JOIN SalesOrder o ON o.order_id = i.order_id
JOIN ShipmentItem si ON si.order_item_id = i.order_item_id
JOIN Shipment s ON s.shipment_id = si.shipment_id
GROUP BY i.order_item_id, i.order_id, o.tracking_number,
         i.product_name_snapshot, i.ordered_quantity
HAVING COUNT(*) > 1 OR SUM(si.cancelled_quantity) > 0
ORDER BY i.order_id, i.order_item_id;
