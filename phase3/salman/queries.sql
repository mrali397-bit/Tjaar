-- Q07. When zones overlap, how does the recorded choice compare with priority?
WITH candidates AS (
    SELECT s.checkout_id, c.zone_id, c.priority_at_check, p.zone_id AS chosen,
           COUNT(*) OVER (PARTITION BY s.selection_id) AS alternatives,
           RANK() OVER (PARTITION BY s.selection_id ORDER BY c.priority_at_check) AS preference
    FROM ZoneSelectionRecord s JOIN ZoneCandidate c ON c.selection_id = s.selection_id
    JOIN DeliveryPolicy p ON p.policy_id = s.policy_id
)
SELECT checkout_id, zone_id, priority_at_check, preference, zone_id = chosen AS selected
FROM candidates WHERE alternatives > 1 ORDER BY checkout_id, preference, zone_id;

-- Q08. Which checkouts have confirmed slots at multiple depots in one zone?
SELECT checkout_id, zone_id, COUNT(DISTINCT slot_id) AS slots,
       GROUP_CONCAT(DISTINCT depot ORDER BY depot) AS depots, SUM(booked) AS places
FROM ConfirmedRoutes
GROUP BY checkout_id, zone_id HAVING COUNT(DISTINCT warehouse_id) > 1
ORDER BY checkout_id, zone_id;

-- Q09. What share of each zone's scheduled capacity was confirmed that day?
SELECT c.zone_id, COUNT(*) AS windows_scheduled, SUM(s.maximum_capacity) AS capacity,
       SUM(u.confirmed_capacity) AS confirmed,
       ROUND(100 * SUM(u.confirmed_capacity) / SUM(s.maximum_capacity),2) AS confirmed_pct
FROM DeliverySlot s JOIN WarehouseCoverage c ON c.coverage_id = s.coverage_id
JOIN SlotUsage u ON u.slot_id = s.slot_id
WHERE s.starts_at >= '2026-12-09' AND s.starts_at < '2026-12-10' AND s.status <> 'cancelled'
GROUP BY c.zone_id ORDER BY confirmed_pct DESC, c.zone_id;
