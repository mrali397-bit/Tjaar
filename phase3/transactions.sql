-- Repeatable on the seed. Keep one connection for the entire example.
-- Save the count correction, try a second correction, then abandon both.
START TRANSACTION;
SELECT batch_id, physical_quantity AS original FROM InventoryBatch WHERE batch_id = 12 FOR UPDATE;
UPDATE InventoryBatch SET physical_quantity = physical_quantity + 1 WHERE batch_id = 12;
SAVEPOINT recount;
UPDATE InventoryBatch SET physical_quantity = physical_quantity + 2 WHERE batch_id = 12;
SELECT physical_quantity AS provisional FROM InventoryBatch WHERE batch_id = 12;
ROLLBACK TO SAVEPOINT recount;
SELECT physical_quantity AS first_count FROM InventoryBatch WHERE batch_id = 12;
ROLLBACK;
SELECT physical_quantity AS restored FROM InventoryBatch WHERE batch_id = 12;
