-- Count all stock for reconciliation. Only usable batches can be sold.
CREATE VIEW InventoryBalance AS
SELECT w.inventory_id, w.warehouse_id, w.item_id, w.reorder_level,
       COALESCE(SUM(b.physical_quantity), 0) AS physical_quantity,
       COALESCE(SUM(b.reserved_quantity), 0) AS reserved_quantity,
       COALESCE(SUM(b.physical_quantity - b.reserved_quantity), 0) AS available_quantity,
       SUM(CASE WHEN b.status = 'available'
                     AND (b.expiration_date IS NULL OR b.expiration_date > CURRENT_DATE)
                THEN b.physical_quantity - b.reserved_quantity ELSE 0 END) AS sellable_quantity
FROM WarehouseInventory AS w
LEFT JOIN InventoryBatch AS b ON b.inventory_id = w.inventory_id
GROUP BY w.inventory_id, w.warehouse_id, w.item_id, w.reorder_level;
