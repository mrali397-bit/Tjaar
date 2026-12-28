-- Q04. Which checkout lines depended on more than one depot?
SELECT c.checkout_id, c.item_id, i.quantity AS requested,
       COUNT(DISTINCT c.warehouse_id) AS depots, SUM(c.units) AS committed,
       i.quantity - SUM(c.units) AS shortfall
FROM CommittedStock c JOIN Checkout k ON k.checkout_id = c.checkout_id
JOIN CartItem i ON i.cart_id = k.cart_id AND i.item_id = c.item_id
GROUP BY c.checkout_id, c.item_id, i.quantity
HAVING COUNT(DISTINCT c.warehouse_id) > 1
ORDER BY c.checkout_id, c.item_id;

-- Q05. How do depots for a shared SKU compare with their reorder levels today?
SELECT b.item_id, w.name, b.physical_quantity, b.sellable_quantity, b.reorder_level,
       b.sellable_quantity - b.reorder_level AS headroom,
       DENSE_RANK() OVER (PARTITION BY b.item_id ORDER BY b.sellable_quantity DESC) AS supply_rank
FROM InventoryBalance b JOIN Warehouse w ON w.warehouse_id = b.warehouse_id
WHERE EXISTS (SELECT 1 FROM WarehouseInventory x
              WHERE x.item_id = b.item_id AND x.warehouse_id <> b.warehouse_id)
ORDER BY b.item_id, supply_rank, b.warehouse_id;

-- Q06. For this dispatch, did the sale clear the earlier holds on each batch?
SELECT m.batch_id, w.warehouse_id,
       SUM(CASE WHEN movement_type = 'hold' THEN reserved_quantity_change ELSE 0 END) AS held,
       -SUM(physical_quantity_change) AS shipped, SUM(reserved_quantity_change) AS still_held
FROM InventoryMovement m JOIN InventoryBatch b ON b.batch_id = m.batch_id
JOIN WarehouseInventory w ON w.inventory_id = b.inventory_id
WHERE m.reference = 'TJ-7012' AND m.movement_type IN ('hold','sale')
GROUP BY m.batch_id, w.warehouse_id
ORDER BY m.batch_id;
