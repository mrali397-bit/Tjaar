-- Fictional data for the December checkout examples.

INSERT INTO DeliveryShift (
    shift_id, warehouse_id, staff_id, starts_at, ends_at, status
) VALUES
    (1, 1, 1, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (2, 2, 2, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (3, 3, 3, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (4, 4, 4, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (5, 5, 5, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (6, 6, 6, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (7, 7, 7, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (8, 8, 8, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (9, 9, 9, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (10, 10, 10, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (11, 11, 11, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed'),
    (12, 12, 12, '2026-12-09 08:00:00', '2026-12-09 18:00:00', 'completed');

INSERT INTO SalesOrder (
    order_id, checkout_id, account_id, tracking_number, delivery_total, order_status,
    placed_at
) VALUES
    (1, 1, 1, 'TJ-7001', 80, 'delivered', '2026-12-08 10:05:00'),
    (2, 2, 2, 'TJ-7002', 100, 'delivered', '2026-12-08 10:05:00'),
    (3, 3, 3, 'TJ-7003', 120, 'delivered', '2026-12-08 10:05:00'),
    (4, 4, 4, 'TJ-7004', 60, 'delivered', '2026-12-08 10:05:00'),
    (5, 5, 5, 'TJ-7005', 80, 'delivered', '2026-12-08 10:05:00'),
    (6, 6, 6, 'TJ-7006', 100, 'delivered', '2026-12-08 10:05:00'),
    (7, 7, 7, 'TJ-7007', 120, 'delivered', '2026-12-08 10:05:00'),
    (8, 8, 8, 'TJ-7008', 60, 'delivered', '2026-12-08 10:05:00'),
    (9, 9, 9, 'TJ-7009', 80, 'delivered', '2026-12-08 10:05:00'),
    (10, 10, 10, 'TJ-7010', 100, 'delivered', '2026-12-08 10:05:00'),
    (11, 11, 11, 'TJ-7011', 120, 'partial', '2026-12-08 10:05:00'),
    (12, 12, 12, 'TJ-7012', 60, 'delivered', '2026-12-08 10:05:00');

INSERT INTO DeliveryDetails (
    delivery_id, order_id, policy_id, recipient_name, contact_email, contact_mobile,
    delivery_address, latitude, longitude, delivery_instructions
) VALUES
    (1, 1, 1, 'Hiba Saeed', 'hiba.saeed@example.com', '0300-0000001', 'House 21, Street 4, F-6, Islamabad', 33.73, 73.075, 'Call at gate'),
    (2, 2, 2, 'Arif Noor', 'arif.noor@example.com', '0300-0000002', 'House 22, Street 5, F-7, Islamabad', 33.72, 73.055, NULL),
    (3, 3, 3, 'Zoya Asif', 'zoya.asif@example.com', '0300-0000003', 'House 23, Street 6, F-8, Islamabad', 33.71, 73.04, 'Call at gate'),
    (4, 4, 4, 'Moiz Khan', 'moiz.khan@example.com', '0300-0000004', 'House 24, Street 7, F-10, Islamabad', 33.695, 73.015, NULL),
    (5, 5, 5, 'Rida Umar', 'rida.umar@example.com', '0300-0000005', 'House 25, Street 8, F-11, Islamabad', 33.69, 72.985, 'Call at gate'),
    (6, 6, 6, 'Faris Shah', 'faris.shah@example.com', '0300-0000006', 'House 26, Street 9, G-6, Islamabad', 33.715, 73.09, NULL),
    (7, 7, 7, 'Mina Sultan', 'mina.sultan@example.com', '0300-0000007', 'House 27, Street 10, G-7, Islamabad', 33.705, 73.07, 'Call at gate'),
    (8, 8, 8, 'Daniyal Aziz', 'daniyal.aziz@example.com', '0300-0000008', 'House 28, Street 11, G-8, Islamabad', 33.697, 73.05, NULL),
    (9, 9, 9, 'Sana Raza', 'sana.raza@example.com', '0300-0000009', 'House 29, Street 12, G-9, Islamabad', 33.685, 73.035, 'Call at gate'),
    (10, 10, 10, 'Anas Malik', 'anas.malik@example.com', '0300-0000010', 'House 30, Street 13, G-10, Islamabad', 33.674, 73.015, NULL),
    (11, 11, 11, 'Hira Akram', 'hira.akram@example.com', '0300-0000011', 'House 31, Street 14, G-11, Islamabad', 33.668, 72.99, 'Call at gate'),
    (12, 12, 12, 'Saad Akbar', 'saad.akbar@example.com', '0300-0000012', 'House 32, Street 15, I-8, Islamabad', 33.668, 73.075, NULL);

INSERT INTO OrderItem (
    order_item_id, order_id, item_id, product_name_snapshot, ordered_quantity,
    unit_price_snapshot, allocated_discount
) VALUES
    (1, 1, 1, 'Black tea', 3, 690, 30),
    (2, 2, 2, 'Basmati rice', 4, 840, 80),
    (3, 3, 3, 'Cotton shirt', 2, 1200, 0),
    (4, 4, 4, 'Steel bottle', 3, 1550, 30),
    (5, 5, 5, 'Oat biscuits', 4, 280, 80),
    (6, 6, 6, 'Laundry powder', 2, 580, 0),
    (7, 7, 7, 'Hand wash', 3, 460, 30),
    (8, 8, 8, 'Bath towel', 4, 950, 80),
    (9, 9, 9, 'Notebook', 2, 320, 0),
    (10, 10, 10, 'Storage box', 3, 780, 30),
    (11, 11, 11, 'Sunflower oil', 4, 610, 80),
    (12, 12, 12, 'Red lentils', 10, 410, 0);

INSERT INTO OrderVariant (
    order_item_id, attribute_name, attribute_value
) VALUES
    (1, 'weight', '500 g'),
    (2, 'weight', '2 kg'),
    (3, 'size', 'M'),
    (4, 'volume', '750 ml'),
    (5, 'weight', '250 g'),
    (6, 'weight', '1 kg'),
    (7, 'volume', '500 ml'),
    (8, 'colour', 'Navy'),
    (9, 'pages', '200'),
    (10, 'volume', '10 L'),
    (11, 'volume', '1 L'),
    (12, 'weight', '1 kg'),
    (3, 'colour', 'Blue');

INSERT INTO Shipment (
    shipment_id, order_id, slot_reservation_id, tracking_number, shipment_status,
    allocated_delivery_fee, estimated_delivery_at, dispatched_at, delivered_at
) VALUES
    (1, 1, 1, 'PK-9001', 'delivered', 80, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:01:00'),
    (2, 2, 2, 'PK-9002', 'delivered', 100, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:02:00'),
    (3, 3, 3, 'PK-9003', 'delivered', 120, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:03:00'),
    (4, 4, 4, 'PK-9004', 'delivered', 60, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:04:00'),
    (5, 5, 5, 'PK-9005', 'delivered', 80, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:05:00'),
    (6, 6, 6, 'PK-9006', 'delivered', 100, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:06:00'),
    (7, 7, 7, 'PK-9007', 'delivered', 120, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:07:00'),
    (8, 8, 8, 'PK-9008', 'delivered', 60, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:08:00'),
    (9, 9, 9, 'PK-9009', 'delivered', 80, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:09:00'),
    (10, 10, 10, 'PK-9010', 'delivered', 100, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:10:00'),
    (11, 11, 11, 'PK-9011', 'partial', 120, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:11:00'),
    (12, 12, 12, 'PK-9012', 'delivered', 30, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:12:00'),
    (13, 12, 13, 'PK-9013', 'delivered', 30, '2026-12-09 12:30:00', '2026-12-09 10:30:00', '2026-12-09 11:13:00');

INSERT INTO ShipmentItem (
    shipment_item_id, shipment_id, order_item_id, reservation_id, allocated_quantity,
    delivered_quantity, cancelled_quantity
) VALUES
    (1, 1, 1, 1, 3, 3, 0),
    (2, 2, 2, 2, 4, 4, 0),
    (3, 3, 3, 3, 2, 2, 0),
    (4, 4, 4, 4, 3, 3, 0),
    (5, 5, 5, 5, 4, 4, 0),
    (6, 6, 6, 6, 2, 2, 0),
    (7, 7, 7, 7, 3, 3, 0),
    (8, 8, 8, 8, 4, 4, 0),
    (9, 9, 9, 9, 2, 2, 0),
    (10, 10, 10, 10, 3, 3, 0),
    (11, 11, 11, 11, 4, 3, 1),
    (12, 12, 12, 12, 6, 6, 0),
    (13, 13, 12, 13, 4, 4, 0);

INSERT INTO DeliveryAssignment (
    assignment_id, shipment_id, shift_id, assignment_status, notes, assigned_at, ended_at
) VALUES
    (1, 1, 1, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:01:00'),
    (2, 2, 2, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:02:00'),
    (3, 3, 3, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:03:00'),
    (4, 4, 4, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:04:00'),
    (5, 5, 5, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:05:00'),
    (6, 6, 6, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:06:00'),
    (7, 7, 7, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:07:00'),
    (8, 8, 8, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:08:00'),
    (9, 9, 9, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:09:00'),
    (10, 10, 10, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:10:00'),
    (11, 11, 11, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:11:00'),
    (12, 12, 12, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:12:00'),
    (13, 13, 11, 'completed', NULL, '2026-12-09 09:00:00', '2026-12-09 11:13:00');

INSERT INTO OrderStatusHistory (
    history_id, order_id, previous_status, new_status, changed_by, reason, changed_at
) VALUES
    (1, 1, NULL, 'placed', 1, 'Checkout completed', '2026-12-08 10:05:00'),
    (101, 1, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:01:00'),
    (2, 2, NULL, 'placed', 2, 'Checkout completed', '2026-12-08 10:05:00'),
    (102, 2, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:02:00'),
    (3, 3, NULL, 'placed', 3, 'Checkout completed', '2026-12-08 10:05:00'),
    (103, 3, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:03:00'),
    (4, 4, NULL, 'placed', 4, 'Checkout completed', '2026-12-08 10:05:00'),
    (104, 4, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:04:00'),
    (5, 5, NULL, 'placed', 5, 'Checkout completed', '2026-12-08 10:05:00'),
    (105, 5, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:05:00'),
    (6, 6, NULL, 'placed', 6, 'Checkout completed', '2026-12-08 10:05:00'),
    (106, 6, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:06:00'),
    (7, 7, NULL, 'placed', 7, 'Checkout completed', '2026-12-08 10:05:00'),
    (107, 7, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:07:00'),
    (8, 8, NULL, 'placed', 8, 'Checkout completed', '2026-12-08 10:05:00'),
    (108, 8, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:08:00'),
    (9, 9, NULL, 'placed', 9, 'Checkout completed', '2026-12-08 10:05:00'),
    (109, 9, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:09:00'),
    (10, 10, NULL, 'placed', 10, 'Checkout completed', '2026-12-08 10:05:00'),
    (110, 10, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:10:00'),
    (11, 11, NULL, 'placed', 11, 'Checkout completed', '2026-12-08 10:05:00'),
    (111, 11, 'placed', 'partial', NULL, 'Last shipment closed', '2026-12-09 11:11:00'),
    (12, 12, NULL, 'placed', 12, 'Checkout completed', '2026-12-08 10:05:00'),
    (112, 12, 'placed', 'delivered', NULL, 'Last shipment closed', '2026-12-09 11:13:00');

INSERT INTO ShipmentStatusHistory (
    history_id, shipment_id, previous_status, new_status, changed_by, reason, changed_at
) VALUES
    (1, 1, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (101, 1, 'dispatched', 'delivered', 101, 'Delivery recorded', '2026-12-09 11:01:00'),
    (2, 2, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (102, 2, 'dispatched', 'delivered', 102, 'Delivery recorded', '2026-12-09 11:02:00'),
    (3, 3, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (103, 3, 'dispatched', 'delivered', 103, 'Delivery recorded', '2026-12-09 11:03:00'),
    (4, 4, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (104, 4, 'dispatched', 'delivered', 104, 'Delivery recorded', '2026-12-09 11:04:00'),
    (5, 5, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (105, 5, 'dispatched', 'delivered', 105, 'Delivery recorded', '2026-12-09 11:05:00'),
    (6, 6, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (106, 6, 'dispatched', 'delivered', 106, 'Delivery recorded', '2026-12-09 11:06:00'),
    (7, 7, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (107, 7, 'dispatched', 'delivered', 107, 'Delivery recorded', '2026-12-09 11:07:00'),
    (8, 8, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (108, 8, 'dispatched', 'delivered', 108, 'Delivery recorded', '2026-12-09 11:08:00'),
    (9, 9, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (109, 9, 'dispatched', 'delivered', 109, 'Delivery recorded', '2026-12-09 11:09:00'),
    (10, 10, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (110, 10, 'dispatched', 'delivered', 110, 'Delivery recorded', '2026-12-09 11:10:00'),
    (11, 11, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (111, 11, 'dispatched', 'partial', 111, 'Delivery recorded', '2026-12-09 11:11:00'),
    (12, 12, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (112, 12, 'dispatched', 'delivered', 112, 'Delivery recorded', '2026-12-09 11:12:00'),
    (13, 13, NULL, 'dispatched', 114, 'Left depot', '2026-12-09 10:30:00'),
    (113, 13, 'dispatched', 'delivered', 111, 'Delivery recorded', '2026-12-09 11:13:00');

INSERT INTO AssignmentHistory (
    history_id, assignment_id, previous_status, new_status, reason, changed_at
) VALUES
    (1, 1, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (101, 1, 'active', 'completed', 'Handover recorded', '2026-12-09 11:01:00'),
    (2, 2, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (102, 2, 'active', 'completed', 'Handover recorded', '2026-12-09 11:02:00'),
    (3, 3, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (103, 3, 'active', 'completed', 'Handover recorded', '2026-12-09 11:03:00'),
    (4, 4, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (104, 4, 'active', 'completed', 'Handover recorded', '2026-12-09 11:04:00'),
    (5, 5, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (105, 5, 'active', 'completed', 'Handover recorded', '2026-12-09 11:05:00'),
    (6, 6, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (106, 6, 'active', 'completed', 'Handover recorded', '2026-12-09 11:06:00'),
    (7, 7, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (107, 7, 'active', 'completed', 'Handover recorded', '2026-12-09 11:07:00'),
    (8, 8, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (108, 8, 'active', 'completed', 'Handover recorded', '2026-12-09 11:08:00'),
    (9, 9, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (109, 9, 'active', 'completed', 'Handover recorded', '2026-12-09 11:09:00'),
    (10, 10, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (110, 10, 'active', 'completed', 'Handover recorded', '2026-12-09 11:10:00'),
    (11, 11, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (111, 11, 'active', 'completed', 'Handover recorded', '2026-12-09 11:11:00'),
    (12, 12, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (112, 12, 'active', 'completed', 'Handover recorded', '2026-12-09 11:12:00'),
    (13, 13, NULL, 'active', 'Driver accepted route', '2026-12-09 09:00:00'),
    (113, 13, 'active', 'completed', 'Handover recorded', '2026-12-09 11:13:00');
