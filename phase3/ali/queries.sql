-- Q13. Compare credits for physical returns and cancellations against purchase snapshots.
SELECT f.refund_id, i.order_id, IF(x.return_item_id IS NULL,'cancellation','return') AS route,
       SUM(x.refunded_quantity) AS units, SUM(x.refund_amount) AS actual_pkr,
       SUM(ROUND(x.refunded_quantity * (i.unit_price_snapshot -
           i.allocated_discount / i.ordered_quantity),2)) AS expected_pkr
FROM Refund f JOIN RefundTargets x ON x.refund_id = f.refund_id
JOIN OrderItem i ON i.order_item_id = x.order_item_id
WHERE f.refund_status = 'completed'
GROUP BY f.refund_id, i.order_id, route ORDER BY f.refund_id;

-- Q14. Which orders retained more than the average after successful credits?
SELECT s.order_id, t.tracking_number, s.paid, s.credited, s.retained,
       DENSE_RANK() OVER (ORDER BY s.retained DESC) AS net_rank
FROM OrderSettlement s JOIN OrderTotals t ON t.order_id = s.order_id
WHERE s.retained > (SELECT AVG(retained) FROM OrderSettlement)
ORDER BY net_rank, s.order_id;

-- Q15. Which failed attempts were followed by a successful retry?
SELECT p.order_id, x.transaction_reference AS failed_attempt, x.amount,
       MIN(y.occurred_at) AS first_recovery, TIMESTAMPDIFF(SECOND,x.occurred_at,MIN(y.occurred_at)) AS seconds_waited
FROM PaymentTransaction x JOIN Payment p ON p.payment_id = x.payment_id
JOIN PaymentTransaction y ON y.payment_id = x.payment_id AND y.result = 'success'
    AND y.occurred_at > x.occurred_at
WHERE x.result = 'failed' AND x.occurred_at >= '2026-12-08' AND x.occurred_at < '2026-12-09'
GROUP BY p.order_id, x.transaction_id, x.transaction_reference, x.amount, x.occurred_at
ORDER BY p.order_id, x.transaction_id;