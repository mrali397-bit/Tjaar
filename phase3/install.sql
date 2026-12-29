-- Run once after Phase 2 in the mysql client, from the repository root.
SOURCE phase3/mujtaba/core.sql
SOURCE phase3/aniq/core.sql
SOURCE phase3/salman/core.sql
SOURCE phase3/sheharyar/core.sql
SOURCE phase3/ali/core.sql

-- Q11 needs line-level quantities as well as the order-level OrderFulfilment view.
CREATE VIEW LineOutcome AS
SELECT i.order_id, i.order_item_id, i.ordered_quantity,
       COALESCE(SUM(x.delivered_quantity), 0) AS delivered,
       COALESCE(SUM(x.cancelled_quantity), 0) AS cancelled
FROM OrderItem i LEFT JOIN ShipmentItem x ON x.order_item_id = i.order_item_id
GROUP BY i.order_id, i.order_item_id, i.ordered_quantity;
