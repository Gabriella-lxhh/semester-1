-- Email 1
SELECT m.restaurant_id, m.name
FROM menu_items m
LEFT JOIN order_item oi
ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;

-- Email 2
SELECT o.order_id, o.customer_id
FROM orders AS o
LEFT JOIN reviews AS r
ON o.order_id = r.order_id
WHERE r.order_id IS NULL;

-- Email 3
SELECT c.name, c.email
FROM customers c
LEFT JOIN loyalty_accounts la
ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;

-- Email 4
SELECT r.name, COUNT(o.order_id) AS order_count
FROM restaurants r
LEFT JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.name
GROUP BY order_count DESC;

-- Email 5
SELECT r.name, COUNT(m.item_id) AS item_count
FROM restaurants r
LEFT JOIN menu_items m
ON r.restaurant_id = m.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY item_count;

-- Email 6
SELECT c.name AS customer_name,
       COALESCE(r.name, '') AS referrer_name
FROM customers c
LEFT JOIN customers r
ON c.referred_by = r.customer_id;

-- Email 7
SELECT d.name AS driver_name, COUNT(o.order_id) AS delivered_count
FROM drivers d
LEFT JOIN orders o
ON d.driver_id = o.driver_id
AND o.status = 'delivered'
GROUP BY d.driver_id, d.name
ORDER BY delivered_count;

-- Email 8
SELECT r.name, 
    COUNT(rv.review_id) AS review_count
FROM restaurants r
LEFT JOIN orders o
ON r.restaurant_id = o.restaurant_id
LEFT JOIN reviews rv
ON o.order_id = rv.order_id
GROUP BY r.restaurant_id, r.name
HAVING COUNT(rv.review_id) = 0;

-- Email 9
SELECT c.name, COUNT(rt.reward_id) AS reward_count
FROM customers c
JOIN loyalty_accounts la
    ON c.customer_id = la.customer_id
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN reward_transactions rt
    ON o.order_id = rt.order_id
WHERE la.tier = 'gold'
GROUP BY c.customer_id, c.name
HAVING COUNT(rt.reward_id) = 0;