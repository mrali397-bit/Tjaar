-- Fictional data for the December checkout examples.

INSERT INTO AuditLog (
    event_id, account_id, entity_type, entity_identifier, action, reason, occurred_at
) VALUES
    (1, 1, 'ShoppingCart', 1, 'update', 'Order placed', '2026-12-08 10:05:00'),
    (2, 113, 'SellableItem', 2, 'update', 'Supplier rate revision', '2026-12-11 09:02:00'),
    (3, 114, 'DeliverySlot', 3, 'update', 'Extra van capacity', '2026-12-07 17:03:00'),
    (4, 104, 'Shipment', 4, 'update', 'Parcel received', '2026-12-09 11:04:00'),
    (5, 115, 'Refund', 5, 'update', 'Credit confirmed', '2026-12-13 09:05:00'),
    (6, 6, 'ShoppingCart', 6, 'update', 'Order placed', '2026-12-08 10:05:00'),
    (7, 113, 'SellableItem', 7, 'update', 'Supplier rate revision', '2026-12-11 09:07:00'),
    (8, 114, 'DeliverySlot', 8, 'update', 'Extra van capacity', '2026-12-07 17:08:00'),
    (9, 109, 'Shipment', 9, 'update', 'Parcel received', '2026-12-09 11:09:00'),
    (10, 115, 'Refund', 10, 'update', 'Credit confirmed', '2026-12-13 09:10:00'),
    (11, 11, 'ShoppingCart', 11, 'update', 'Order placed', '2026-12-08 10:05:00'),
    (12, 113, 'SellableItem', 12, 'update', 'Supplier rate revision', '2026-12-11 09:12:00');

INSERT INTO AuditStateValue (
    event_id, state_side, field_name, field_value
) VALUES
    (1, 'before', 'status', 'open'),
    (1, 'after', 'status', 'converted'),
    (2, 'before', 'current_price', '840'),
    (2, 'after', 'current_price', '880'),
    (3, 'before', 'maximum_capacity', '10'),
    (3, 'after', 'maximum_capacity', '13'),
    (4, 'before', 'shipment_status', 'dispatched'),
    (4, 'after', 'shipment_status', 'delivered'),
    (5, 'before', 'refund_status', 'pending'),
    (5, 'after', 'refund_status', 'completed'),
    (6, 'before', 'status', 'open'),
    (6, 'after', 'status', 'converted'),
    (7, 'before', 'current_price', '460'),
    (7, 'after', 'current_price', '500'),
    (8, 'before', 'maximum_capacity', '10'),
    (8, 'after', 'maximum_capacity', '18'),
    (9, 'before', 'shipment_status', 'dispatched'),
    (9, 'after', 'shipment_status', 'delivered'),
    (10, 'before', 'refund_status', 'pending'),
    (10, 'after', 'refund_status', 'completed'),
    (11, 'before', 'status', 'open'),
    (11, 'after', 'status', 'converted'),
    (12, 'before', 'current_price', '410'),
    (12, 'after', 'current_price', '450');
