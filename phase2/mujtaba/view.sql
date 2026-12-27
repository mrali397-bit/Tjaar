-- Show a shopper the original price and today's price side by side.
CREATE VIEW CartPrices AS
SELECT c.cart_id, ci.cart_item_id, s.sku, ci.quantity, ci.price_at_added,
       s.current_price, ci.quantity * (s.current_price - ci.price_at_added) AS price_change
FROM ShoppingCart AS c
JOIN CartItem AS ci ON ci.cart_id = c.cart_id
JOIN SellableItem AS s ON s.item_id = ci.item_id;
