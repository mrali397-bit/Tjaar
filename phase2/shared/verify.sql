-- Run after the sample inserts. The first result should have no short tables.
SELECT COUNT(*) AS base_tables, SUM(row_count) AS sample_rows,
       MIN(row_count) AS smallest_table,
       SUM(row_count < 10) AS short_tables
FROM (
    SELECT 'Account' AS table_name, COUNT(*) AS row_count FROM Account
    UNION ALL
    SELECT 'CustomerProfile' AS table_name, COUNT(*) AS row_count FROM CustomerProfile
    UNION ALL
    SELECT 'StaffProfile' AS table_name, COUNT(*) AS row_count FROM StaffProfile
    UNION ALL
    SELECT 'ShoppingSession' AS table_name, COUNT(*) AS row_count FROM ShoppingSession
    UNION ALL
    SELECT 'EmailVerification' AS table_name, COUNT(*) AS row_count FROM EmailVerification
    UNION ALL
    SELECT 'ShoppingCart' AS table_name, COUNT(*) AS row_count FROM ShoppingCart
    UNION ALL
    SELECT 'Wishlist' AS table_name, COUNT(*) AS row_count FROM Wishlist
    UNION ALL
    SELECT 'Category' AS table_name, COUNT(*) AS row_count FROM Category
    UNION ALL
    SELECT 'Product' AS table_name, COUNT(*) AS row_count FROM Product
    UNION ALL
    SELECT 'SellableItem' AS table_name, COUNT(*) AS row_count FROM SellableItem
    UNION ALL
    SELECT 'ItemVariantAttribute' AS table_name, COUNT(*) AS row_count FROM ItemVariantAttribute
    UNION ALL
    SELECT 'ProductImage' AS table_name, COUNT(*) AS row_count FROM ProductImage
    UNION ALL
    SELECT 'PriceHistory' AS table_name, COUNT(*) AS row_count FROM PriceHistory
    UNION ALL
    SELECT 'CartItem' AS table_name, COUNT(*) AS row_count FROM CartItem
    UNION ALL
    SELECT 'WishlistItem' AS table_name, COUNT(*) AS row_count FROM WishlistItem
    UNION ALL
    SELECT 'Checkout' AS table_name, COUNT(*) AS row_count FROM Checkout
    UNION ALL
    SELECT 'Warehouse' AS table_name, COUNT(*) AS row_count FROM Warehouse
    UNION ALL
    SELECT 'DeliveryZone' AS table_name, COUNT(*) AS row_count FROM DeliveryZone
    UNION ALL
    SELECT 'WarehouseCoverage' AS table_name, COUNT(*) AS row_count FROM WarehouseCoverage
    UNION ALL
    SELECT 'DeliveryPolicy' AS table_name, COUNT(*) AS row_count FROM DeliveryPolicy
    UNION ALL
    SELECT 'ZoneRestriction' AS table_name, COUNT(*) AS row_count FROM ZoneRestriction
    UNION ALL
    SELECT 'RegionalProductRestriction' AS table_name, COUNT(*) AS row_count FROM RegionalProductRestriction
    UNION ALL
    SELECT 'ZoneSelectionRecord' AS table_name, COUNT(*) AS row_count FROM ZoneSelectionRecord
    UNION ALL
    SELECT 'ZoneCandidate' AS table_name, COUNT(*) AS row_count FROM ZoneCandidate
    UNION ALL
    SELECT 'DeliverySlot' AS table_name, COUNT(*) AS row_count FROM DeliverySlot
    UNION ALL
    SELECT 'SlotReservation' AS table_name, COUNT(*) AS row_count FROM SlotReservation
    UNION ALL
    SELECT 'SlotCapacityHistory' AS table_name, COUNT(*) AS row_count FROM SlotCapacityHistory
    UNION ALL
    SELECT 'WarehouseInventory' AS table_name, COUNT(*) AS row_count FROM WarehouseInventory
    UNION ALL
    SELECT 'InventoryBatch' AS table_name, COUNT(*) AS row_count FROM InventoryBatch
    UNION ALL
    SELECT 'InventoryReservation' AS table_name, COUNT(*) AS row_count FROM InventoryReservation
    UNION ALL
    SELECT 'InventoryMovement' AS table_name, COUNT(*) AS row_count FROM InventoryMovement
    UNION ALL
    SELECT 'StockTransfer' AS table_name, COUNT(*) AS row_count FROM StockTransfer
    UNION ALL
    SELECT 'StockTransferItem' AS table_name, COUNT(*) AS row_count FROM StockTransferItem
    UNION ALL
    SELECT 'DeliveryShift' AS table_name, COUNT(*) AS row_count FROM DeliveryShift
    UNION ALL
    SELECT 'SalesOrder' AS table_name, COUNT(*) AS row_count FROM SalesOrder
    UNION ALL
    SELECT 'DeliveryDetails' AS table_name, COUNT(*) AS row_count FROM DeliveryDetails
    UNION ALL
    SELECT 'OrderItem' AS table_name, COUNT(*) AS row_count FROM OrderItem
    UNION ALL
    SELECT 'OrderVariant' AS table_name, COUNT(*) AS row_count FROM OrderVariant
    UNION ALL
    SELECT 'Shipment' AS table_name, COUNT(*) AS row_count FROM Shipment
    UNION ALL
    SELECT 'ShipmentItem' AS table_name, COUNT(*) AS row_count FROM ShipmentItem
    UNION ALL
    SELECT 'DeliveryAssignment' AS table_name, COUNT(*) AS row_count FROM DeliveryAssignment
    UNION ALL
    SELECT 'OrderStatusHistory' AS table_name, COUNT(*) AS row_count FROM OrderStatusHistory
    UNION ALL
    SELECT 'ShipmentStatusHistory' AS table_name, COUNT(*) AS row_count FROM ShipmentStatusHistory
    UNION ALL
    SELECT 'AssignmentHistory' AS table_name, COUNT(*) AS row_count FROM AssignmentHistory
    UNION ALL
    SELECT 'Payment' AS table_name, COUNT(*) AS row_count FROM Payment
    UNION ALL
    SELECT 'PaymentTransaction' AS table_name, COUNT(*) AS row_count FROM PaymentTransaction
    UNION ALL
    SELECT 'ReturnRequest' AS table_name, COUNT(*) AS row_count FROM ReturnRequest
    UNION ALL
    SELECT 'ReturnItem' AS table_name, COUNT(*) AS row_count FROM ReturnItem
    UNION ALL
    SELECT 'ReturnStatusHistory' AS table_name, COUNT(*) AS row_count FROM ReturnStatusHistory
    UNION ALL
    SELECT 'Refund' AS table_name, COUNT(*) AS row_count FROM Refund
    UNION ALL
    SELECT 'RefundItem' AS table_name, COUNT(*) AS row_count FROM RefundItem
    UNION ALL
    SELECT 'RefundTransaction' AS table_name, COUNT(*) AS row_count FROM RefundTransaction
    UNION ALL
    SELECT 'RefundStatusHistory' AS table_name, COUNT(*) AS row_count FROM RefundStatusHistory
    UNION ALL
    SELECT 'AuditLog' AS table_name, COUNT(*) AS row_count FROM AuditLog
    UNION ALL
    SELECT 'AuditStateValue' AS table_name, COUNT(*) AS row_count FROM AuditStateValue
) AS counts;

-- These checks test the supplied sample, including completed deliveries.
-- Every row below should have zero violations.
SELECT 'customer checkout' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT o.order_id FROM SalesOrder o
    JOIN Checkout c ON c.checkout_id = o.checkout_id
    JOIN ShoppingCart a ON a.cart_id = c.cart_id
    JOIN ShoppingSession s ON s.session_id = a.session_id
    LEFT JOIN CustomerProfile p ON p.account_id = o.account_id
    WHERE p.customer_id IS NULL OR NOT (s.account_id <=> o.account_id) OR c.status <> 'completed'
       OR o.placed_at NOT BETWEEN c.created_at AND c.expires_at
) AS invalid_rows
UNION ALL
SELECT 'catalog coverage' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT p.product_id FROM Product p
    WHERE NOT EXISTS (SELECT 1 FROM SellableItem i WHERE i.product_id = p.product_id)
) AS invalid_rows
UNION ALL
SELECT 'warehouse movements' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT b.batch_id FROM InventoryBatch b
    LEFT JOIN InventoryMovement m ON m.batch_id = b.batch_id
    GROUP BY b.batch_id, b.physical_quantity, b.reserved_quantity
    HAVING COALESCE(SUM(m.physical_quantity_change), 0) <> b.physical_quantity
        OR COALESCE(SUM(m.reserved_quantity_change), 0) <> b.reserved_quantity
) AS invalid_rows
UNION ALL
SELECT 'checkout stock' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT r.reservation_id FROM InventoryReservation r
    JOIN CartItem c ON c.cart_item_id = r.cart_item_id
    JOIN Checkout k ON k.checkout_id = r.checkout_id
    JOIN InventoryBatch b ON b.batch_id = r.batch_id
    JOIN WarehouseInventory w ON w.inventory_id = b.inventory_id
    JOIN SellableItem i ON i.item_id = w.item_id
    JOIN Product p ON p.product_id = i.product_id
    WHERE c.cart_id <> k.cart_id OR w.item_id <> c.item_id
       OR (p.requires_expiry_tracking AND b.expiration_date IS NULL)
       OR DATE(r.reserved_at) >= b.expiration_date
) AS invalid_rows
UNION ALL
SELECT 'transfer source' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT x.transfer_item_id FROM StockTransferItem x
    JOIN StockTransfer t ON t.transfer_id = x.transfer_id
    JOIN InventoryBatch b ON b.batch_id = x.batch_id
    JOIN WarehouseInventory w ON w.inventory_id = b.inventory_id
    WHERE t.source_warehouse_id <> w.warehouse_id
) AS invalid_rows
UNION ALL
SELECT 'delivery address and version' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT s.selection_id FROM ZoneSelectionRecord s
    JOIN DeliveryPolicy p ON p.policy_id = s.policy_id
    JOIN DeliveryZone z ON z.zone_id = p.zone_id
    LEFT JOIN ZoneCandidate c ON c.selection_id = s.selection_id AND c.zone_id = p.zone_id
    WHERE c.zone_id IS NULL OR s.evaluated_at < p.effective_from OR s.evaluated_at >= p.effective_until
       OR NOT ST_Contains(z.geographic_boundary, POINT(s.longitude, s.latitude))
) AS invalid_rows
UNION ALL
SELECT 'capacity' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT slot_id FROM SlotUsage WHERE reserved_capacity + confirmed_capacity > maximum_capacity
) AS invalid_rows
UNION ALL
SELECT 'order completeness' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT o.order_id FROM SalesOrder o
    LEFT JOIN DeliveryDetails d ON d.order_id = o.order_id
    LEFT JOIN OrderTotals t ON t.order_id = o.order_id
    JOIN Checkout c ON c.checkout_id = o.checkout_id
    WHERE d.delivery_id IS NULL OR t.order_id IS NULL OR t.grand_total <> c.quoted_total
       OR NOT EXISTS (SELECT 1 FROM ZoneSelectionRecord z
                      WHERE z.checkout_id = c.checkout_id AND z.policy_id = d.policy_id)
) AS invalid_rows
UNION ALL
SELECT 'shipment route' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT s.shipment_id FROM Shipment s
    JOIN SalesOrder o ON o.order_id = s.order_id
    JOIN DeliveryDetails d ON d.order_id = o.order_id
    JOIN DeliveryPolicy p ON p.policy_id = d.policy_id
    JOIN SlotReservation r ON r.slot_reservation_id = s.slot_reservation_id
    JOIN DeliverySlot t ON t.slot_id = r.slot_id
    JOIN WarehouseCoverage c ON c.coverage_id = t.coverage_id
    JOIN DeliveryAssignment a ON a.shipment_id = s.shipment_id
    JOIN DeliveryShift h ON h.shift_id = a.shift_id
    WHERE o.checkout_id <> r.checkout_id OR p.zone_id <> c.zone_id OR r.status <> 'confirmed'
       OR h.warehouse_id <> c.warehouse_id OR a.assigned_at NOT BETWEEN h.starts_at AND h.ends_at
) AS invalid_rows
UNION ALL
SELECT 'shipment source' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT l.shipment_item_id FROM ShipmentItem l
    JOIN Shipment s ON s.shipment_id = l.shipment_id
    JOIN SlotReservation z ON z.slot_reservation_id = s.slot_reservation_id
    JOIN DeliverySlot t ON t.slot_id = z.slot_id
    JOIN WarehouseCoverage c ON c.coverage_id = t.coverage_id
    JOIN InventoryReservation r ON r.reservation_id = l.reservation_id
    JOIN InventoryBatch b ON b.batch_id = r.batch_id
    JOIN WarehouseInventory w ON w.inventory_id = b.inventory_id
    JOIN OrderItem i ON i.order_item_id = l.order_item_id
    WHERE i.order_id <> s.order_id OR r.checkout_id <> z.checkout_id OR w.warehouse_id <> c.warehouse_id
       OR w.item_id <> i.item_id OR l.allocated_quantity > r.reserved_quantity
       OR DATE(s.dispatched_at) >= b.expiration_date
) AS invalid_rows
UNION ALL
SELECT 'fulfilled units' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT i.order_item_id FROM OrderItem i
    LEFT JOIN ShipmentItem s ON s.order_item_id = i.order_item_id
    GROUP BY i.order_item_id, i.ordered_quantity
    HAVING COALESCE(SUM(s.allocated_quantity), 0) <> i.ordered_quantity
        OR SUM(s.delivered_quantity + s.cancelled_quantity) <> i.ordered_quantity
) AS invalid_rows
UNION ALL
SELECT 'delivery charges' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT o.order_id FROM SalesOrder o
    LEFT JOIN Shipment s ON s.order_id = o.order_id
    GROUP BY o.order_id, o.delivery_total HAVING SUM(s.allocated_delivery_fee) <> o.delivery_total
) AS invalid_rows
UNION ALL
SELECT 'payment settlement' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT o.order_id FROM OrderTotals o
    LEFT JOIN Payment p ON p.order_id = o.order_id
    LEFT JOIN PaymentTransaction t ON t.payment_id = p.payment_id AND t.result = 'success'
    GROUP BY o.order_id, o.grand_total HAVING COALESCE(SUM(t.amount), 0) <> o.grand_total
) AS invalid_rows
UNION ALL
SELECT 'physical returns' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT i.shipment_item_id FROM ReturnItem i
    JOIN ShipmentItem s ON s.shipment_item_id = i.shipment_item_id
    JOIN Shipment h ON h.shipment_id = s.shipment_id
    JOIN ReturnRequest r ON r.return_id = i.return_id
    GROUP BY i.shipment_item_id, s.delivered_quantity
    HAVING SUM(i.accepted_quantity) > s.delivered_quantity OR SUM(h.order_id <> r.order_id) > 0
) AS invalid_rows
UNION ALL
SELECT 'refund ownership' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT x.refund_item_id FROM RefundTargets x
    JOIN Refund f ON f.refund_id = x.refund_id
    JOIN Payment p ON p.payment_id = f.payment_id
    JOIN OrderItem i ON i.order_item_id = x.order_item_id
    LEFT JOIN ReturnItem t ON t.return_item_id = x.return_item_id
    LEFT JOIN ReturnRequest r ON r.return_id = f.return_id
    WHERE p.order_id <> i.order_id OR r.order_id <> p.order_id OR NOT (f.return_id <=> t.return_id)
) AS invalid_rows
UNION ALL
SELECT 'refund quantities and prices' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT x.order_item_id FROM RefundTargets x
    JOIN OrderItem i ON i.order_item_id = x.order_item_id
    GROUP BY x.order_item_id, i.ordered_quantity, i.unit_price_snapshot, i.allocated_discount
    HAVING SUM(x.refunded_quantity) > i.ordered_quantity
        OR SUM(x.refund_amount) > i.ordered_quantity * i.unit_price_snapshot - i.allocated_discount
        OR SUM(x.refund_amount) <> ROUND(SUM(x.refunded_quantity) *
           (i.unit_price_snapshot - i.allocated_discount / i.ordered_quantity), 2)
) AS invalid_rows
UNION ALL
SELECT 'accepted units' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT r.return_item_id FROM ReturnItem r
    JOIN RefundItem f ON f.return_item_id = r.return_item_id
    GROUP BY r.return_item_id, r.accepted_quantity HAVING SUM(f.refunded_quantity) > r.accepted_quantity
) AS invalid_rows
UNION ALL
SELECT 'refund total' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT r.refund_id FROM Refund r
    LEFT JOIN RefundItem x ON x.refund_id = r.refund_id
    GROUP BY r.refund_id, r.delivery_fee_refund, r.refund_amount
    HAVING COALESCE(SUM(x.refund_amount), 0) + r.delivery_fee_refund <> r.refund_amount
) AS invalid_rows
UNION ALL
SELECT 'refund settlement' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT r.refund_id FROM Refund r
    LEFT JOIN RefundTransaction t ON t.refund_id = r.refund_id AND t.result = 'success'
    WHERE r.refund_status = 'completed'
    GROUP BY r.refund_id, r.refund_amount HAVING COALESCE(SUM(t.amount), 0) <> r.refund_amount
) AS invalid_rows
UNION ALL
SELECT 'payment ceiling' AS sample_check, COUNT(*) AS violations
FROM (
    SELECT p.payment_id FROM Payment p
    JOIN Refund r ON r.payment_id = p.payment_id AND r.refund_status = 'completed'
    GROUP BY p.payment_id HAVING SUM(r.refund_amount) > COALESCE(
        (SELECT SUM(t.amount) FROM PaymentTransaction t
         WHERE t.payment_id = p.payment_id AND t.result = 'success'), 0)
) AS invalid_rows;
