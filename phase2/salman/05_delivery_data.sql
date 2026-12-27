-- Fictional data for the December checkout examples.

INSERT INTO Warehouse (
    warehouse_id, name, address, latitude, longitude, operating_status
) VALUES
    (1, 'F-6 depot', 'Plot 11, F-6, Islamabad', 33.733, 73.079, 'open'),
    (2, 'F-7 depot', 'Plot 12, F-7, Islamabad', 33.723, 73.059, 'open'),
    (3, 'F-8 depot', 'Plot 13, F-8, Islamabad', 33.713, 73.044, 'open'),
    (4, 'F-10 depot', 'Plot 14, F-10, Islamabad', 33.698, 73.019, 'open'),
    (5, 'F-11 depot', 'Plot 15, F-11, Islamabad', 33.693, 72.989, 'open'),
    (6, 'G-6 depot', 'Plot 16, G-6, Islamabad', 33.718, 73.094, 'open'),
    (7, 'G-7 depot', 'Plot 17, G-7, Islamabad', 33.708, 73.074, 'open'),
    (8, 'G-8 depot', 'Plot 18, G-8, Islamabad', 33.7, 73.054, 'open'),
    (9, 'G-9 depot', 'Plot 19, G-9, Islamabad', 33.688, 73.039, 'open'),
    (10, 'G-10 depot', 'Plot 20, G-10, Islamabad', 33.677, 73.019, 'open'),
    (11, 'G-11 depot', 'Plot 21, G-11, Islamabad', 33.671, 72.994, 'open'),
    (12, 'I-8 depot', 'Plot 22, I-8, Islamabad', 33.671, 73.079, 'open');

INSERT INTO DeliveryZone (
    zone_id, name, geographic_boundary, priority, is_active
) VALUES
    (1, 'F-6', ST_GeomFromText('POLYGON((73.0610 33.7180, 73.0890 33.7180, 73.0890 33.7420, 73.0610 33.7420, 73.0610 33.7180))'), 1, 1),
    (2, 'F-7', ST_GeomFromText('POLYGON((73.0410 33.7080, 73.0780 33.7080, 73.0780 33.7320, 73.0410 33.7320, 73.0410 33.7080))'), 2, 1),
    (3, 'F-8', ST_GeomFromText('POLYGON((73.0260 33.6980, 73.0540 33.6980, 73.0540 33.7220, 73.0260 33.7220, 73.0260 33.6980))'), 3, 1),
    (4, 'F-10', ST_GeomFromText('POLYGON((73.0010 33.6830, 73.0290 33.6830, 73.0290 33.7070, 73.0010 33.7070, 73.0010 33.6830))'), 4, 1),
    (5, 'F-11', ST_GeomFromText('POLYGON((72.9710 33.6780, 72.9990 33.6780, 72.9990 33.7020, 72.9710 33.7020, 72.9710 33.6780))'), 5, 1),
    (6, 'G-6', ST_GeomFromText('POLYGON((73.0760 33.7030, 73.1040 33.7030, 73.1040 33.7270, 73.0760 33.7270, 73.0760 33.7030))'), 6, 1),
    (7, 'G-7', ST_GeomFromText('POLYGON((73.0560 33.6930, 73.0840 33.6930, 73.0840 33.7170, 73.0560 33.7170, 73.0560 33.6930))'), 7, 1),
    (8, 'G-8', ST_GeomFromText('POLYGON((73.0360 33.6850, 73.0640 33.6850, 73.0640 33.7090, 73.0360 33.7090, 73.0360 33.6850))'), 8, 1),
    (9, 'G-9', ST_GeomFromText('POLYGON((73.0210 33.6730, 73.0490 33.6730, 73.0490 33.6970, 73.0210 33.6970, 73.0210 33.6730))'), 9, 1),
    (10, 'G-10', ST_GeomFromText('POLYGON((73.0010 33.6620, 73.0290 33.6620, 73.0290 33.6860, 73.0010 33.6860, 73.0010 33.6620))'), 10, 1),
    (11, 'G-11', ST_GeomFromText('POLYGON((72.9760 33.6560, 73.0040 33.6560, 73.0040 33.6800, 72.9760 33.6800, 72.9760 33.6560))'), 11, 1),
    (12, 'I-8', ST_GeomFromText('POLYGON((73.0610 33.6560, 73.0890 33.6560, 73.0890 33.6800, 73.0610 33.6800, 73.0610 33.6560))'), 12, 1);

INSERT INTO WarehouseCoverage (
    coverage_id, warehouse_id, zone_id, service_priority, is_active
) VALUES
    (1, 1, 1, 1, 1),
    (2, 2, 2, 1, 1),
    (3, 3, 3, 1, 1),
    (4, 4, 4, 1, 1),
    (5, 5, 5, 1, 1),
    (6, 6, 6, 1, 1),
    (7, 7, 7, 1, 1),
    (8, 8, 8, 1, 1),
    (9, 9, 9, 1, 1),
    (10, 10, 10, 1, 1),
    (11, 11, 11, 1, 1),
    (12, 12, 12, 1, 1),
    (13, 11, 12, 2, 1);

INSERT INTO DeliveryPolicy (
    policy_id, zone_id, delivery_fee, minimum_order_value, estimated_delivery_minutes,
    effective_from, effective_until
) VALUES
    (1, 1, 80, 300, 50, '2026-12-01 00:00:00', NULL),
    (2, 2, 100, 300, 55, '2026-12-01 00:00:00', NULL),
    (3, 3, 120, 300, 60, '2026-12-01 00:00:00', NULL),
    (4, 4, 60, 300, 45, '2026-12-01 00:00:00', NULL),
    (5, 5, 80, 300, 50, '2026-12-01 00:00:00', NULL),
    (6, 6, 100, 300, 55, '2026-12-01 00:00:00', NULL),
    (7, 7, 120, 300, 60, '2026-12-01 00:00:00', NULL),
    (8, 8, 60, 300, 45, '2026-12-01 00:00:00', NULL),
    (9, 9, 80, 300, 50, '2026-12-01 00:00:00', NULL),
    (10, 10, 100, 300, 55, '2026-12-01 00:00:00', NULL),
    (11, 11, 120, 300, 60, '2026-12-01 00:00:00', NULL),
    (12, 12, 60, 300, 45, '2026-12-01 00:00:00', NULL);

INSERT INTO ZoneRestriction (
    restriction_id, zone_id, restriction_type, reason, starts_at, ends_at
) VALUES
    (1, 1, 'road closure', 'Street repairs in F-6', '2026-12-15 07:00:00', '2026-12-15 11:00:00'),
    (2, 2, 'road closure', 'Street repairs in F-7', '2026-12-16 07:00:00', '2026-12-16 11:00:00'),
    (3, 3, 'road closure', 'Street repairs in F-8', '2026-12-17 07:00:00', '2026-12-17 11:00:00'),
    (4, 4, 'road closure', 'Street repairs in F-10', '2026-12-18 07:00:00', '2026-12-18 11:00:00'),
    (5, 5, 'road closure', 'Street repairs in F-11', '2026-12-19 07:00:00', '2026-12-19 11:00:00'),
    (6, 6, 'road closure', 'Street repairs in G-6', '2026-12-20 07:00:00', '2026-12-20 11:00:00'),
    (7, 7, 'road closure', 'Street repairs in G-7', '2026-12-21 07:00:00', '2026-12-21 11:00:00'),
    (8, 8, 'road closure', 'Street repairs in G-8', '2026-12-22 07:00:00', '2026-12-22 11:00:00'),
    (9, 9, 'road closure', 'Street repairs in G-9', '2026-12-23 07:00:00', '2026-12-23 11:00:00'),
    (10, 10, 'road closure', 'Street repairs in G-10', '2026-12-24 07:00:00', '2026-12-24 11:00:00'),
    (11, 11, 'road closure', 'Street repairs in G-11', '2026-12-25 07:00:00', '2026-12-25 11:00:00'),
    (12, 12, 'road closure', 'Street repairs in I-8', '2026-12-26 07:00:00', '2026-12-26 11:00:00');

INSERT INTO RegionalProductRestriction (
    restriction_id, zone_id, product_id, reason, starts_at, ends_at
) VALUES
    (1, 1, 2, 'Temporary distribution hold in F-6', '2026-12-15 09:00:00', '2026-12-17 18:00:00'),
    (2, 2, 3, 'Temporary distribution hold in F-7', '2026-12-16 09:00:00', '2026-12-18 18:00:00'),
    (3, 3, 4, 'Temporary distribution hold in F-8', '2026-12-17 09:00:00', '2026-12-19 18:00:00'),
    (4, 4, 5, 'Temporary distribution hold in F-10', '2026-12-18 09:00:00', '2026-12-20 18:00:00'),
    (5, 5, 6, 'Temporary distribution hold in F-11', '2026-12-19 09:00:00', '2026-12-21 18:00:00'),
    (6, 6, 7, 'Temporary distribution hold in G-6', '2026-12-20 09:00:00', '2026-12-22 18:00:00'),
    (7, 7, 8, 'Temporary distribution hold in G-7', '2026-12-21 09:00:00', '2026-12-23 18:00:00'),
    (8, 8, 9, 'Temporary distribution hold in G-8', '2026-12-22 09:00:00', '2026-12-24 18:00:00'),
    (9, 9, 10, 'Temporary distribution hold in G-9', '2026-12-23 09:00:00', '2026-12-25 18:00:00'),
    (10, 10, 11, 'Temporary distribution hold in G-10', '2026-12-24 09:00:00', '2026-12-26 18:00:00'),
    (11, 11, 12, 'Temporary distribution hold in G-11', '2026-12-25 09:00:00', '2026-12-27 18:00:00'),
    (12, 12, 1, 'Temporary distribution hold in I-8', '2026-12-26 09:00:00', '2026-12-28 18:00:00');

INSERT INTO ZoneSelectionRecord (
    selection_id, checkout_id, policy_id, latitude, longitude, selection_result,
    selection_reason, evaluated_at
) VALUES
    (1, 1, 1, 33.73, 73.075, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (2, 2, 2, 33.72, 73.055, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (3, 3, 3, 33.71, 73.04, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (4, 4, 4, 33.695, 73.015, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (5, 5, 5, 33.69, 72.985, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (6, 6, 6, 33.715, 73.09, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (7, 7, 7, 33.705, 73.07, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (8, 8, 8, 33.697, 73.05, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (9, 9, 9, 33.685, 73.035, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (10, 10, 10, 33.674, 73.015, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (11, 11, 11, 33.668, 72.99, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (12, 12, 12, 33.668, 73.075, 'selected', 'Eligible delivery address', '2026-12-08 10:01:00'),
    (13, 13, NULL, 33.72, 73.055, 'rejected', 'No stock for large shirt', '2026-12-08 09:26:00');

INSERT INTO ZoneCandidate (
    selection_id, zone_id, priority_at_check
) VALUES
    (1, 1, 1),
    (2, 2, 2),
    (3, 3, 3),
    (4, 4, 4),
    (5, 5, 5),
    (6, 6, 6),
    (7, 7, 7),
    (8, 8, 8),
    (9, 9, 9),
    (10, 10, 10),
    (11, 11, 11),
    (12, 12, 12),
    (13, 2, 2),
    (1, 2, 2);

INSERT INTO DeliverySlot (
    slot_id, coverage_id, starts_at, ends_at, maximum_capacity, status
) VALUES
    (1, 1, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 11, 'closed'),
    (2, 2, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 12, 'closed'),
    (3, 3, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 13, 'closed'),
    (4, 4, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 14, 'closed'),
    (5, 5, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 15, 'closed'),
    (6, 6, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 16, 'closed'),
    (7, 7, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 17, 'closed'),
    (8, 8, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 18, 'closed'),
    (9, 9, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 19, 'closed'),
    (10, 10, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 20, 'closed'),
    (11, 11, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 21, 'closed'),
    (12, 12, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 22, 'closed'),
    (13, 13, '2026-12-09 11:00:00', '2026-12-09 13:00:00', 23, 'closed');

INSERT INTO SlotReservation (
    slot_reservation_id, slot_id, checkout_id, reserved_capacity, status, reserved_at,
    expires_at, confirmed_at
) VALUES
    (1, 1, 1, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (2, 2, 2, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (3, 3, 3, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (4, 4, 4, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (5, 5, 5, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (6, 6, 6, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (7, 7, 7, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (8, 8, 8, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (9, 9, 9, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (10, 10, 10, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (11, 11, 11, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (12, 12, 12, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00'),
    (13, 13, 12, 1, 'confirmed', '2026-12-08 10:02:00', '2026-12-08 10:17:00', '2026-12-08 10:05:00');

INSERT INTO SlotCapacityHistory (
    capacity_record_id, slot_id, previous_capacity, new_capacity, reason, changed_at
) VALUES
    (1, 1, 10, 11, 'Extra van capacity', '2026-12-07 17:01:00'),
    (2, 2, 10, 12, 'Extra van capacity', '2026-12-07 17:02:00'),
    (3, 3, 10, 13, 'Extra van capacity', '2026-12-07 17:03:00'),
    (4, 4, 10, 14, 'Extra van capacity', '2026-12-07 17:04:00'),
    (5, 5, 10, 15, 'Extra van capacity', '2026-12-07 17:05:00'),
    (6, 6, 10, 16, 'Extra van capacity', '2026-12-07 17:06:00'),
    (7, 7, 10, 17, 'Extra van capacity', '2026-12-07 17:07:00'),
    (8, 8, 10, 18, 'Extra van capacity', '2026-12-07 17:08:00'),
    (9, 9, 10, 19, 'Extra van capacity', '2026-12-07 17:09:00'),
    (10, 10, 10, 20, 'Extra van capacity', '2026-12-07 17:10:00'),
    (11, 11, 10, 21, 'Extra van capacity', '2026-12-07 17:11:00'),
    (12, 12, 10, 22, 'Extra van capacity', '2026-12-07 17:12:00'),
    (13, 13, 10, 23, 'Extra van capacity', '2026-12-07 17:13:00');
