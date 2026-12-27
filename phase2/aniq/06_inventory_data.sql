-- Fictional data for the December checkout examples.

INSERT INTO WarehouseInventory (
    inventory_id, warehouse_id, item_id, reorder_level
) VALUES
    (1, 1, 1, 9),
    (2, 2, 2, 10),
    (3, 3, 3, 11),
    (4, 4, 4, 12),
    (5, 5, 5, 13),
    (6, 6, 6, 14),
    (7, 7, 7, 15),
    (8, 8, 8, 16),
    (9, 9, 9, 17),
    (10, 10, 10, 18),
    (11, 11, 11, 19),
    (12, 12, 12, 20),
    (13, 11, 12, 21);

INSERT INTO InventoryBatch (
    batch_id, inventory_id, batch_number, manufacture_date, expiration_date,
    physical_quantity, reserved_quantity, status, received_at
) VALUES
    (1, 1, 'DEC-01', '2026-11-20', '2027-05-31', 19, 0, 'available', '2026-12-06 08:00:00'),
    (2, 2, 'DEC-02', '2026-11-20', '2027-05-31', 20, 0, 'available', '2026-12-06 08:00:00'),
    (3, 3, 'DEC-03', '2026-11-20', NULL, 24, 0, 'available', '2026-12-06 08:00:00'),
    (4, 4, 'DEC-04', '2026-11-20', NULL, 25, 0, 'available', '2026-12-06 08:00:00'),
    (5, 5, 'DEC-05', '2026-11-20', '2027-05-31', 26, 0, 'available', '2026-12-06 08:00:00'),
    (6, 6, 'DEC-06', '2026-11-20', NULL, 30, 0, 'available', '2026-12-06 08:00:00'),
    (7, 7, 'DEC-07', '2026-11-20', '2027-05-31', 31, 0, 'available', '2026-12-06 08:00:00'),
    (8, 8, 'DEC-08', '2026-11-20', NULL, 32, 0, 'available', '2026-12-06 08:00:00'),
    (9, 9, 'DEC-09', '2026-11-20', NULL, 36, 0, 'available', '2026-12-06 08:00:00'),
    (10, 10, 'DEC-10', '2026-11-20', NULL, 37, 0, 'available', '2026-12-06 08:00:00'),
    (11, 11, 'DEC-11', '2026-11-20', '2027-05-31', 39, 0, 'available', '2026-12-06 08:00:00'),
    (12, 12, 'DEC-12', '2026-11-20', '2027-05-31', 38, 0, 'available', '2026-12-06 08:00:00'),
    (13, 13, 'DEC-12', '2026-11-20', '2027-05-31', 42, 0, 'available', '2026-12-06 08:00:00');

INSERT INTO InventoryReservation (
    reservation_id, batch_id, checkout_id, cart_item_id, reserved_quantity, status,
    reserved_at, expires_at, finalized_at
) VALUES
    (1, 1, 1, 1, 3, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (2, 2, 2, 2, 4, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (3, 3, 3, 3, 2, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (4, 4, 4, 4, 3, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (5, 5, 5, 5, 4, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (6, 6, 6, 6, 2, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (7, 7, 7, 7, 3, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (8, 8, 8, 8, 4, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (9, 9, 9, 9, 2, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (10, 10, 10, 10, 3, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (11, 11, 11, 11, 4, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (12, 12, 12, 12, 6, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (13, 13, 12, 12, 4, 'committed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00');

INSERT INTO InventoryMovement (
    movement_id, batch_id, movement_type, physical_quantity_change,
    reserved_quantity_change, reason, reference, occurred_at
) VALUES
    (10, 1, 'receipt', 22, 0, 'Opening delivery', 'GRN-1', '2026-12-06 08:00:00'),
    (11, 1, 'hold', 0, 3, 'Checkout hold', 'TJ-7001', '2026-12-08 10:02:00'),
    (12, 1, 'sale', -3, -3, 'Picked for dispatch', 'TJ-7001', '2026-12-09 10:00:00'),
    (20, 2, 'receipt', 24, 0, 'Opening delivery', 'GRN-2', '2026-12-06 08:00:00'),
    (21, 2, 'hold', 0, 4, 'Checkout hold', 'TJ-7002', '2026-12-08 10:02:00'),
    (22, 2, 'sale', -4, -4, 'Picked for dispatch', 'TJ-7002', '2026-12-09 10:00:00'),
    (30, 3, 'receipt', 26, 0, 'Opening delivery', 'GRN-3', '2026-12-06 08:00:00'),
    (31, 3, 'hold', 0, 2, 'Checkout hold', 'TJ-7003', '2026-12-08 10:02:00'),
    (32, 3, 'sale', -2, -2, 'Picked for dispatch', 'TJ-7003', '2026-12-09 10:00:00'),
    (40, 4, 'receipt', 28, 0, 'Opening delivery', 'GRN-4', '2026-12-06 08:00:00'),
    (41, 4, 'hold', 0, 3, 'Checkout hold', 'TJ-7004', '2026-12-08 10:02:00'),
    (42, 4, 'sale', -3, -3, 'Picked for dispatch', 'TJ-7004', '2026-12-09 10:00:00'),
    (50, 5, 'receipt', 30, 0, 'Opening delivery', 'GRN-5', '2026-12-06 08:00:00'),
    (51, 5, 'hold', 0, 4, 'Checkout hold', 'TJ-7005', '2026-12-08 10:02:00'),
    (52, 5, 'sale', -4, -4, 'Picked for dispatch', 'TJ-7005', '2026-12-09 10:00:00'),
    (60, 6, 'receipt', 32, 0, 'Opening delivery', 'GRN-6', '2026-12-06 08:00:00'),
    (61, 6, 'hold', 0, 2, 'Checkout hold', 'TJ-7006', '2026-12-08 10:02:00'),
    (62, 6, 'sale', -2, -2, 'Picked for dispatch', 'TJ-7006', '2026-12-09 10:00:00'),
    (70, 7, 'receipt', 34, 0, 'Opening delivery', 'GRN-7', '2026-12-06 08:00:00'),
    (71, 7, 'hold', 0, 3, 'Checkout hold', 'TJ-7007', '2026-12-08 10:02:00'),
    (72, 7, 'sale', -3, -3, 'Picked for dispatch', 'TJ-7007', '2026-12-09 10:00:00'),
    (80, 8, 'receipt', 36, 0, 'Opening delivery', 'GRN-8', '2026-12-06 08:00:00'),
    (81, 8, 'hold', 0, 4, 'Checkout hold', 'TJ-7008', '2026-12-08 10:02:00'),
    (82, 8, 'sale', -4, -4, 'Picked for dispatch', 'TJ-7008', '2026-12-09 10:00:00'),
    (90, 9, 'receipt', 38, 0, 'Opening delivery', 'GRN-9', '2026-12-06 08:00:00'),
    (91, 9, 'hold', 0, 2, 'Checkout hold', 'TJ-7009', '2026-12-08 10:02:00'),
    (92, 9, 'sale', -2, -2, 'Picked for dispatch', 'TJ-7009', '2026-12-09 10:00:00'),
    (100, 10, 'receipt', 40, 0, 'Opening delivery', 'GRN-10', '2026-12-06 08:00:00'),
    (101, 10, 'hold', 0, 3, 'Checkout hold', 'TJ-7010', '2026-12-08 10:02:00'),
    (102, 10, 'sale', -3, -3, 'Picked for dispatch', 'TJ-7010', '2026-12-09 10:00:00'),
    (110, 11, 'receipt', 42, 0, 'Opening delivery', 'GRN-11', '2026-12-06 08:00:00'),
    (111, 11, 'hold', 0, 4, 'Checkout hold', 'TJ-7011', '2026-12-08 10:02:00'),
    (112, 11, 'sale', -3, -3, 'Picked for dispatch', 'TJ-7011', '2026-12-09 10:00:00'),
    (113, 11, 'release', 0, -1, 'One unit cancelled', 'TJ-7011', '2026-12-09 09:45:00'),
    (120, 12, 'receipt', 44, 0, 'Opening delivery', 'GRN-12', '2026-12-06 08:00:00'),
    (121, 12, 'hold', 0, 6, 'Checkout hold', 'TJ-7012', '2026-12-08 10:02:00'),
    (122, 12, 'sale', -6, -6, 'Picked for dispatch', 'TJ-7012', '2026-12-09 10:00:00'),
    (130, 13, 'receipt', 46, 0, 'Opening delivery', 'GRN-13', '2026-12-06 08:00:00'),
    (131, 13, 'hold', 0, 4, 'Checkout hold', 'TJ-7012', '2026-12-08 10:02:00'),
    (132, 13, 'sale', -4, -4, 'Picked for dispatch', 'TJ-7012', '2026-12-09 10:00:00');

INSERT INTO StockTransfer (
    transfer_id, source_warehouse_id, destination_warehouse_id, status, reason,
    requested_at, dispatched_at, received_at
) VALUES
    (1, 1, 2, 'requested', 'Replenish F-7 depot', '2026-12-13 11:01:00', NULL, NULL),
    (2, 2, 3, 'requested', 'Replenish F-8 depot', '2026-12-13 11:02:00', NULL, NULL),
    (3, 3, 4, 'requested', 'Replenish F-10 depot', '2026-12-13 11:03:00', NULL, NULL),
    (4, 4, 5, 'requested', 'Replenish F-11 depot', '2026-12-13 11:04:00', NULL, NULL),
    (5, 5, 6, 'requested', 'Replenish G-6 depot', '2026-12-13 11:05:00', NULL, NULL),
    (6, 6, 7, 'requested', 'Replenish G-7 depot', '2026-12-13 11:06:00', NULL, NULL),
    (7, 7, 8, 'requested', 'Replenish G-8 depot', '2026-12-13 11:07:00', NULL, NULL),
    (8, 8, 9, 'requested', 'Replenish G-9 depot', '2026-12-13 11:08:00', NULL, NULL),
    (9, 9, 10, 'requested', 'Replenish G-10 depot', '2026-12-13 11:09:00', NULL, NULL),
    (10, 10, 11, 'requested', 'Replenish G-11 depot', '2026-12-13 11:10:00', NULL, NULL),
    (11, 11, 12, 'requested', 'Replenish I-8 depot', '2026-12-13 11:11:00', NULL, NULL),
    (12, 12, 1, 'requested', 'Replenish F-6 depot', '2026-12-13 11:12:00', NULL, NULL);

INSERT INTO StockTransferItem (
    transfer_item_id, transfer_id, batch_id, requested_quantity, dispatched_quantity,
    received_quantity
) VALUES
    (1, 1, 1, 4, 0, 0),
    (2, 2, 2, 5, 0, 0),
    (3, 3, 3, 6, 0, 0),
    (4, 4, 4, 7, 0, 0),
    (5, 5, 5, 8, 0, 0),
    (6, 6, 6, 9, 0, 0),
    (7, 7, 7, 10, 0, 0),
    (8, 8, 8, 11, 0, 0),
    (9, 9, 9, 12, 0, 0),
    (10, 10, 10, 13, 0, 0),
    (11, 11, 11, 14, 0, 0),
    (12, 12, 12, 15, 0, 0);
