-- OPTIONAL. Run once on a disposable copy after the demo. Persists two ledger entries.
-- Each call owns its transaction. Do not wrap in START TRANSACTION.
CALL AdjustStock(12, 1, 91001, 'Extra pack found during recount');
SELECT b.batch_id, b.physical_quantity, m.movement_id, m.physical_quantity_change
FROM InventoryBatch b JOIN InventoryMovement m ON m.batch_id = b.batch_id
WHERE m.movement_id = 91001;
CALL AdjustStock(12, -1, 91002, 'Reverse the practice correction');
SELECT b.batch_id, b.physical_quantity, SUM(m.physical_quantity_change) AS ledger_quantity
FROM InventoryBatch b JOIN InventoryMovement m ON m.batch_id = b.batch_id
WHERE b.batch_id = 12 GROUP BY b.batch_id, b.physical_quantity;
