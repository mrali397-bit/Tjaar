-- Fictional data for the December checkout examples.

INSERT INTO Payment (
    payment_id, order_id, payment_method, requested_amount, payment_status,
    receipt_reference, created_at
) VALUES
    (1, 1, 'wallet', 2120, 'paid', 'RC-301', '2026-12-08 10:05:00'),
    (2, 2, 'bank', 3380, 'paid', 'RC-302', '2026-12-08 10:05:00'),
    (3, 3, 'cod', 2520, 'paid', 'RC-303', '2026-12-08 10:05:00'),
    (4, 4, 'card', 4680, 'paid', 'RC-304', '2026-12-08 10:05:00'),
    (5, 5, 'wallet', 1120, 'paid', 'RC-305', '2026-12-08 10:05:00'),
    (6, 6, 'bank', 1260, 'paid', 'RC-306', '2026-12-08 10:05:00'),
    (7, 7, 'cod', 1470, 'paid', 'RC-307', '2026-12-08 10:05:00'),
    (8, 8, 'card', 3780, 'paid', 'RC-308', '2026-12-08 10:05:00'),
    (9, 9, 'wallet', 720, 'paid', 'RC-309', '2026-12-08 10:05:00'),
    (10, 10, 'bank', 2410, 'paid', 'RC-310', '2026-12-08 10:05:00'),
    (11, 11, 'card', 2480, 'paid', 'RC-311', '2026-12-08 10:05:00'),
    (12, 12, 'card', 4160, 'paid', 'RC-312', '2026-12-08 10:05:00');

INSERT INTO PaymentTransaction (
    transaction_id, transaction_reference, payment_id, transaction_type, amount, result,
    occurred_at
) VALUES
    (1, 'PAY-5101', 1, 'charge', 2120, 'success', '2026-12-08 10:06:00'),
    (2, 'PAY-5102', 2, 'charge', 3380, 'success', '2026-12-08 10:06:00'),
    (3, 'PAY-5103', 3, 'collection', 2520, 'success', '2026-12-09 11:03:00'),
    (4, 'PAY-5104', 4, 'charge', 4680, 'success', '2026-12-08 10:06:00'),
    (5, 'PAY-5105', 5, 'charge', 1120, 'success', '2026-12-08 10:06:00'),
    (6, 'PAY-5106', 6, 'charge', 1260, 'success', '2026-12-08 10:06:00'),
    (7, 'PAY-5107', 7, 'collection', 1470, 'success', '2026-12-09 11:07:00'),
    (8, 'PAY-5108', 8, 'charge', 3780, 'success', '2026-12-08 10:06:00'),
    (9, 'PAY-5109', 9, 'charge', 720, 'success', '2026-12-08 10:06:00'),
    (10, 'PAY-5110', 10, 'charge', 2410, 'success', '2026-12-08 10:06:00'),
    (11, 'PAY-5111', 11, 'charge', 2480, 'success', '2026-12-08 10:06:00'),
    (12, 'PAY-5112', 12, 'charge', 4160, 'success', '2026-12-08 10:06:00'),
    (13, 'PAY-FAIL-8', 8, 'charge', 3780, 'failed', '2026-12-08 10:05:00');

INSERT INTO ReturnRequest (
    return_id, return_reference, order_id, return_status, reason, requested_at,
    resolved_at
) VALUES
    (1, 'RET-801', 1, 'approved', 'Torn outer pouch', '2026-12-10 11:01:00', '2026-12-12 10:01:00'),
    (2, 'RET-802', 2, 'approved', 'Split seam', '2026-12-10 11:02:00', '2026-12-12 10:02:00'),
    (3, 'RET-803', 3, 'approved', 'Wrong size label', '2026-12-10 11:03:00', '2026-12-12 10:03:00'),
    (4, 'RET-804', 4, 'approved', 'Dented base', '2026-12-10 11:04:00', '2026-12-12 10:04:00'),
    (5, 'RET-805', 5, 'approved', 'Crushed packet', '2026-12-10 11:05:00', '2026-12-12 10:05:00'),
    (6, 'RET-806', 6, 'approved', 'Leaking bag', '2026-12-10 11:06:00', '2026-12-12 10:06:00'),
    (7, 'RET-807', 7, 'approved', 'Broken pump', '2026-12-10 11:07:00', '2026-12-12 10:07:00'),
    (8, 'RET-808', 8, 'approved', 'Loose stitching', '2026-12-10 11:08:00', '2026-12-12 10:08:00'),
    (9, 'RET-809', 9, 'approved', 'Missing pages', '2026-12-10 11:09:00', '2026-12-12 10:09:00'),
    (10, 'RET-810', 10, 'approved', 'Cracked lid', '2026-12-10 11:10:00', '2026-12-12 10:10:00');

INSERT INTO ReturnItem (
    return_item_id, return_id, shipment_item_id, requested_quantity, accepted_quantity,
    item_condition, reason, restock_decision
) VALUES
    (1, 1, 1, 1, 1, 'Inspection complete', 'Torn outer pouch', 'quarantine'),
    (2, 2, 2, 1, 1, 'Inspection complete', 'Split seam', 'quarantine'),
    (3, 3, 3, 1, 1, 'Inspection complete', 'Wrong size label', 'quarantine'),
    (4, 4, 4, 1, 1, 'Inspection complete', 'Dented base', 'quarantine'),
    (5, 5, 5, 1, 1, 'Inspection complete', 'Crushed packet', 'quarantine'),
    (6, 6, 6, 1, 1, 'Inspection complete', 'Leaking bag', 'quarantine'),
    (7, 7, 7, 1, 1, 'Inspection complete', 'Broken pump', 'quarantine'),
    (8, 8, 8, 1, 1, 'Inspection complete', 'Loose stitching', 'quarantine'),
    (9, 9, 9, 1, 1, 'Inspection complete', 'Missing pages', 'quarantine'),
    (10, 10, 10, 1, 1, 'Inspection complete', 'Cracked lid', 'quarantine');

INSERT INTO ReturnStatusHistory (
    history_id, return_id, previous_status, new_status, reason, changed_at
) VALUES
    (1, 1, NULL, 'requested', 'Torn outer pouch', '2026-12-10 11:01:00'),
    (101, 1, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:01:00'),
    (2, 2, NULL, 'requested', 'Split seam', '2026-12-10 11:02:00'),
    (102, 2, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:02:00'),
    (3, 3, NULL, 'requested', 'Wrong size label', '2026-12-10 11:03:00'),
    (103, 3, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:03:00'),
    (4, 4, NULL, 'requested', 'Dented base', '2026-12-10 11:04:00'),
    (104, 4, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:04:00'),
    (5, 5, NULL, 'requested', 'Crushed packet', '2026-12-10 11:05:00'),
    (105, 5, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:05:00'),
    (6, 6, NULL, 'requested', 'Leaking bag', '2026-12-10 11:06:00'),
    (106, 6, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:06:00'),
    (7, 7, NULL, 'requested', 'Broken pump', '2026-12-10 11:07:00'),
    (107, 7, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:07:00'),
    (8, 8, NULL, 'requested', 'Loose stitching', '2026-12-10 11:08:00'),
    (108, 8, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:08:00'),
    (9, 9, NULL, 'requested', 'Missing pages', '2026-12-10 11:09:00'),
    (109, 9, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:09:00'),
    (10, 10, NULL, 'requested', 'Cracked lid', '2026-12-10 11:10:00'),
    (110, 10, 'requested', 'approved', 'Inspection passed', '2026-12-12 10:10:00');

INSERT INTO Refund (
    refund_id, refund_reference, payment_id, return_id, refund_amount,
    delivery_fee_refund, refund_reason, refund_status, requested_at, completed_at
) VALUES
    (1, 'RF-901', 1, 1, 680, 0, 'Torn outer pouch', 'completed', '2026-12-12 12:01:00', '2026-12-13 09:01:00'),
    (2, 'RF-902', 2, 2, 820, 0, 'Split seam', 'completed', '2026-12-12 12:02:00', '2026-12-13 09:02:00'),
    (3, 'RF-903', 3, 3, 1200, 0, 'Wrong size label', 'completed', '2026-12-12 12:03:00', '2026-12-13 09:03:00'),
    (4, 'RF-904', 4, 4, 1540, 0, 'Dented base', 'completed', '2026-12-12 12:04:00', '2026-12-13 09:04:00'),
    (5, 'RF-905', 5, 5, 260, 0, 'Crushed packet', 'completed', '2026-12-12 12:05:00', '2026-12-13 09:05:00'),
    (6, 'RF-906', 6, 6, 580, 0, 'Leaking bag', 'completed', '2026-12-12 12:06:00', '2026-12-13 09:06:00'),
    (7, 'RF-907', 7, 7, 450, 0, 'Broken pump', 'completed', '2026-12-12 12:07:00', '2026-12-13 09:07:00'),
    (8, 'RF-908', 8, 8, 930, 0, 'Loose stitching', 'completed', '2026-12-12 12:08:00', '2026-12-13 09:08:00'),
    (9, 'RF-909', 9, 9, 320, 0, 'Missing pages', 'completed', '2026-12-12 12:09:00', '2026-12-13 09:09:00'),
    (10, 'RF-910', 10, 10, 770, 0, 'Cracked lid', 'completed', '2026-12-12 12:10:00', '2026-12-13 09:10:00'),
    (11, 'RF-911', 11, NULL, 590, 0, 'Cancelled unit', 'completed', '2026-12-12 12:11:00', '2026-12-13 09:11:00');

INSERT INTO RefundItem (
    refund_item_id, refund_id, order_item_id, return_item_id, refunded_quantity,
    refund_amount, reason
) VALUES
    (1, 1, NULL, 1, 1, 680, 'Torn outer pouch'),
    (2, 2, NULL, 2, 1, 820, 'Split seam'),
    (3, 3, NULL, 3, 1, 1200, 'Wrong size label'),
    (4, 4, NULL, 4, 1, 1540, 'Dented base'),
    (5, 5, NULL, 5, 1, 260, 'Crushed packet'),
    (6, 6, NULL, 6, 1, 580, 'Leaking bag'),
    (7, 7, NULL, 7, 1, 450, 'Broken pump'),
    (8, 8, NULL, 8, 1, 930, 'Loose stitching'),
    (9, 9, NULL, 9, 1, 320, 'Missing pages'),
    (10, 10, NULL, 10, 1, 770, 'Cracked lid'),
    (11, 11, 11, NULL, 1, 590, 'Cancelled unit');

INSERT INTO RefundTransaction (
    transaction_id, transaction_reference, refund_id, amount, result, occurred_at
) VALUES
    (1, 'CREDIT-401', 1, 680, 'success', '2026-12-13 09:01:00'),
    (2, 'CREDIT-402', 2, 820, 'success', '2026-12-13 09:02:00'),
    (3, 'CREDIT-403', 3, 1200, 'success', '2026-12-13 09:03:00'),
    (4, 'CREDIT-404', 4, 1540, 'success', '2026-12-13 09:04:00'),
    (5, 'CREDIT-405', 5, 260, 'success', '2026-12-13 09:05:00'),
    (6, 'CREDIT-406', 6, 580, 'success', '2026-12-13 09:06:00'),
    (7, 'CREDIT-407', 7, 450, 'success', '2026-12-13 09:07:00'),
    (8, 'CREDIT-408', 8, 930, 'success', '2026-12-13 09:08:00'),
    (9, 'CREDIT-409', 9, 320, 'success', '2026-12-13 09:09:00'),
    (10, 'CREDIT-410', 10, 770, 'success', '2026-12-13 09:10:00'),
    (11, 'CREDIT-411', 11, 590, 'success', '2026-12-13 09:11:00');

INSERT INTO RefundStatusHistory (
    history_id, refund_id, previous_status, new_status, reason, changed_at
) VALUES
    (1, 1, NULL, 'pending', 'Torn outer pouch', '2026-12-12 12:01:00'),
    (101, 1, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:01:00'),
    (2, 2, NULL, 'pending', 'Split seam', '2026-12-12 12:02:00'),
    (102, 2, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:02:00'),
    (3, 3, NULL, 'pending', 'Wrong size label', '2026-12-12 12:03:00'),
    (103, 3, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:03:00'),
    (4, 4, NULL, 'pending', 'Dented base', '2026-12-12 12:04:00'),
    (104, 4, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:04:00'),
    (5, 5, NULL, 'pending', 'Crushed packet', '2026-12-12 12:05:00'),
    (105, 5, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:05:00'),
    (6, 6, NULL, 'pending', 'Leaking bag', '2026-12-12 12:06:00'),
    (106, 6, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:06:00'),
    (7, 7, NULL, 'pending', 'Broken pump', '2026-12-12 12:07:00'),
    (107, 7, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:07:00'),
    (8, 8, NULL, 'pending', 'Loose stitching', '2026-12-12 12:08:00'),
    (108, 8, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:08:00'),
    (9, 9, NULL, 'pending', 'Missing pages', '2026-12-12 12:09:00'),
    (109, 9, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:09:00'),
    (10, 10, NULL, 'pending', 'Cracked lid', '2026-12-12 12:10:00'),
    (110, 10, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:10:00'),
    (11, 11, NULL, 'pending', 'Cancelled unit', '2026-12-12 12:11:00'),
    (111, 11, 'pending', 'completed', 'Credit confirmed', '2026-12-13 09:11:00');
