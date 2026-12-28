-- One row per cart. Keep the sum at the original prices separate from a fresh quote.
CREATE VIEW CartValue AS
SELECT c.cart_id, c.status, COUNT(p.cart_item_id) AS line_count,
       COALESCE(SUM(p.quantity), 0) AS units,
       COALESCE(SUM(p.quantity * p.price_at_added), 0) AS original_pkr,
       COALESCE(SUM(p.quantity * p.current_price), 0) AS current_pkr,
       COALESCE(SUM(p.price_change), 0) AS change_pkr
FROM ShoppingCart c LEFT JOIN CartPrices p ON p.cart_id = c.cart_id
GROUP BY c.cart_id, c.status;

CREATE INDEX ix_cart_added ON CartItem(added_at, cart_id, quantity);

DELIMITER $$
CREATE PROCEDURE ShowCart(IN p_checkout INT)
READS SQL DATA
BEGIN
    SELECT k.checkout_id, v.cart_id, p.sku, p.quantity, p.price_at_added,
           p.current_price, p.price_change, v.original_pkr AS cart_at_addition,
           v.current_pkr AS cart_today
    FROM Checkout k JOIN CartValue v ON v.cart_id = k.cart_id
    JOIN CartPrices p ON p.cart_id = k.cart_id
    WHERE k.checkout_id = p_checkout
    ORDER BY p.cart_item_id;
END$$

-- A quantity can change in place. Moving a line or rewriting its price loses history.
CREATE TRIGGER protect_cart_origin BEFORE UPDATE ON CartItem
FOR EACH ROW
BEGIN
    IF NEW.cart_id <> OLD.cart_id OR NEW.item_id <> OLD.item_id
       OR NEW.price_at_added <> OLD.price_at_added OR NEW.added_at <> OLD.added_at THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cart origin and added price are fixed';
    END IF;
    IF NEW.quantity <> OLD.quantity AND
       (SELECT status FROM ShoppingCart WHERE cart_id = OLD.cart_id FOR SHARE) <> 'open' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only open carts allow quantity edits';
    END IF;
END$$
DELIMITER ;
