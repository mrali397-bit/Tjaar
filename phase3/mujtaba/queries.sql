-- Q01. Which converted baskets gained more in rupees than the converted average?
SELECT v.cart_id, s.account_id, v.units, v.original_pkr, v.current_pkr, v.change_pkr
FROM CartValue v JOIN ShoppingCart c ON c.cart_id = v.cart_id
JOIN ShoppingSession s ON s.session_id = c.session_id
WHERE v.status = 'converted' AND v.change_pkr >
      (SELECT AVG(change_pkr) FROM CartValue WHERE status = 'converted')
ORDER BY v.change_pkr DESC, v.cart_id;

-- Q02. How much merchandise was left behind by shoppers whose checkout expired?
SELECT v.cart_id, v.line_count, v.units, v.original_pkr, v.current_pkr,
       MAX(k.expires_at) AS last_expiry
FROM CartValue v JOIN Checkout k ON k.cart_id = v.cart_id
WHERE k.status = 'expired' AND NOT EXISTS (
    SELECT 1 FROM Checkout x WHERE x.cart_id = v.cart_id AND x.status = 'completed'
)
GROUP BY v.cart_id, v.line_count, v.units, v.original_pkr, v.current_pkr
ORDER BY v.cart_id;

-- Q03. Rank carts by units added during the a ten-minute window.
WITH activity AS (
    SELECT cart_id, SUM(quantity) AS added_units, COUNT(*) AS added_lines
    FROM CartItem
    WHERE added_at >= '2026-12-08 09:15' AND added_at < '2026-12-08 09:25'
    GROUP BY cart_id
)
SELECT a.*, c.status, DENSE_RANK() OVER (ORDER BY added_units DESC) AS volume_rank
FROM activity a JOIN ShoppingCart c ON c.cart_id = a.cart_id
ORDER BY volume_rank, a.cart_id;
