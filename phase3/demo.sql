-- Run one selection at a time. Change 12 to 3 or 11 to trace another purchase.
SET @checkout = 12;

-- 1. mujtaba / How much did the same basket cost at both prices?
CALL ShowCart(@checkout);

-- 2. aniq / Which depots supplied the packs?
CALL ShowStock(@checkout);

-- 3. salman / Why do two slots point to the same zone?
CALL ShowRoutes(@checkout);

-- 4. sheharyar / How do two shipments become one invoice?
SET @order_id = (SELECT order_id FROM SalesOrder WHERE checkout_id = @checkout);
CALL ShowFulfilment(@order_id);

-- 5. ali / How much money actually changed hands?
CALL ShowSettlement(@checkout);

-- The return and the cancellation. Compare a previous purchase price with a new quote.
CALL ShowCart(3);
CALL ShowSettlement(3);
SET @partial_order = (SELECT order_id FROM SalesOrder WHERE checkout_id = 11);
CALL ShowFulfilment(@partial_order);
CALL ShowSettlement(11);
