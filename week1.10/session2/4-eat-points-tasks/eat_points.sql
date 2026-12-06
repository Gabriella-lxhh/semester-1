-- Q1
SELECT name, points_cost
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost;

-- Q2
SELECT COUNT(*) AS account_count
FROM loyalty_accounts
WHERE date_created >= '2026-11-01'
AND date_created < '2026-12-01';

-- Q3
INSERT INTO rewards (name, points_cost, tier_required)
VALUES ('Free garlic bread', 150, 'bronze');

-- Q4: Check before the update
SELECT account_id, tier
FROM loyalty_accounts
WHERE account_id = 5;

-- Update account 5 to silver
UPDATE loyalty_accounts
SET tier = 'silver'
WHERE account_id = 5;

-- Check after the update
SELECT account_id, tier
FROM loyalty_accounts
WHERE account_id = 5;

-- Q5
-- The CHECK constraint rejects 'platinum' because the tier must be bronze, silver, or gold.
-- UPDATE loyalty_accounts
-- SET tier = 'paltinum'
-- WHERE account_id =6

