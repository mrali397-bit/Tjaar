-- Aggregate both ledgers independently. A retry must not multiply a refund.
CREATE VIEW OrderSettlement AS
SELECT o.order_id, o.checkout_id, t.grand_total,
       COALESCE(c.paid,0) AS paid, COALESCE(r.credited,0) AS credited,
       COALESCE(c.paid,0) - COALESCE(r.credited,0) AS retained
FROM SalesOrder o JOIN OrderTotals t ON t.order_id = o.order_id
LEFT JOIN (
    SELECT p.order_id, SUM(x.amount) AS paid
    FROM Payment p JOIN PaymentTransaction x ON x.payment_id = p.payment_id
    WHERE x.result = 'success' GROUP BY p.order_id
) c ON c.order_id = o.order_id
LEFT JOIN (
    SELECT p.order_id, SUM(x.amount) AS credited
    FROM Payment p JOIN Refund f ON f.payment_id = p.payment_id
    JOIN RefundTransaction x ON x.refund_id = f.refund_id
    WHERE x.result = 'success' GROUP BY p.order_id
) r ON r.order_id = o.order_id;

CREATE INDEX ix_payment_result_time ON PaymentTransaction(result, occurred_at, payment_id);

DELIMITER $$
CREATE PROCEDURE ShowSettlement(IN p_checkout INT)
READS SQL DATA
BEGIN
    SELECT order_id, grand_total, paid, credited, retained, paid - grand_total AS charge_error
    FROM OrderSettlement WHERE checkout_id = p_checkout;
END$$

-- Check a new refund's payment against the order on its return request.
CREATE TRIGGER check_refund_order BEFORE INSERT ON Refund
FOR EACH ROW
BEGIN
    IF NEW.return_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM Payment p JOIN ReturnRequest r ON r.order_id = p.order_id
        WHERE p.payment_id = NEW.payment_id AND r.return_id = NEW.return_id
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Return and payment belong to different orders';
    END IF;
END$$

CREATE TRIGGER protect_refund_links BEFORE UPDATE ON Refund
FOR EACH ROW
BEGIN
    IF NEW.payment_id <> OLD.payment_id OR NOT (NEW.return_id <=> OLD.return_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Refund links cannot be reassigned';
    END IF;
END$$
DELIMITER ;