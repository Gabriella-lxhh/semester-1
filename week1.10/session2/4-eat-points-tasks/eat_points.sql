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

-- Q6
SELECT SUM(points_cost) AS total_points_spent,
       ROUND(AVG(points_cost), 1) AS average_points_spent
FROM reward_transactions;

-- Q7
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier
HAVING COUNT(*) > 10;

-- Q8
SELECT c.name
FROM loyalty_accounts AS a
JOIN customers AS c ON a.customer_id = c.customer_id
WHERE a.tier = 'gold';

-- Q9
SELECT r.name,
       COUNT(t.reward_id) AS times_used,
       COALESCE(SUM(t.points_cost), 0) AS total_points_spent
FROM rewards AS r
LEFT JOIN reward_transactions AS t
ON r.reward_id = t.reward_id
GROUP BY r.reward_id, r.name
ORDER BY times_used DESC;

-- Q10
SELECT r.name AS reward_name, o.order_time
FROM reward_transactions AS t
JOIN rewards AS r
ON t.reward_id = r.reward_id
JOIN orders AS o
ON t.order_id = o.order_id;

-- Q11
SELECT c.name AS customer_name, SUM(t.points_cost) AS total_points_spent
FROM reward_transactions AS t
JOIN orders AS o
ON t.order_id = o.order_id
JOIN customers AS c
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(t.points_cost) > 500
ORDER BY total_points_spent DESC;

-- Q12
-- Q12
SELECT t.order_id, r.name AS reward_name,a.tier AS current_tier, r.tier_required
FROM reward_transactions AS t
JOIN rewards AS r
ON t.reward_id = r.reward_id
JOIN orders AS o
ON t.order_id = o.order_id
JOIN loyalty_accounts AS a
ON o.customer_id = a.customer_id
WHERE CASE a.tier
          WHEN 'bronze' THEN 1
          WHEN 'silver' THEN 2
          WHEN 'gold' THEN 3
      END
    < CASE r.tier_required
          WHEN 'bronze' THEN 1
          WHEN 'silver' THEN 2
          WHEN 'gold' THEN 3
      END;

-- Q13
-- Points earned
SELECT a.account_id, COUNT(o.order_id) * 50 AS points_earned
FROM loyalty_accounts AS a
LEFT JOIN orders AS o
ON a.customer_id = o.customer_id
AND DATE(o.order_time) >= DATE(a.date_created)
GROUP BY a.account_id
ORDER BY a.account_id;
-- Points spent
SELECT a.account_id, COALESCE(SUM(t.points_cost), 0) AS points_spent
FROM loyalty_accounts AS a
LEFT JOIN orders AS o
ON a.customer_id = o.customer_id
LEFT JOIN reward_transactions AS t
ON o.order_id = t.order_id
GROUP BY a.account_id
ORDER BY a.account_id;

-- Q14
-- Q14
CREATE TABLE loyalty_tier_history (
    history_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    tier TEXT NOT NULL CHECK (tier IN ('bronze', 'silver', 'gold')),
    changed_at TEXT NOT NULL,
    FOREIGN KEY (account_id) REFERENCES loyalty_accounts(account_id)
);
