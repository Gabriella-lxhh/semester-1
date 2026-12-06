-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier;
-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name AS restaurant_name
FROM orders AS o
JOIN restaurants AS r 
ON o.restaurant_id = r.restaurant_id;
-- Show each menu item's name next to its restaurant's name.
SELECT m.name AS item_name, r.name AS restaurant_name
FROM menu_items AS m
JOIN restaurants AS r
ON m.restaurant_id = r.restaurant_id;
-- Show each loyalty account's tier next to the customer's name.
SELECT l.tier, c.name AS customer_name
FROM loyalty_accounts AS l
JOIN customers AS c
ON l.customer_id = c.customer_id;
-- List all orders from Italian restaurants, newest first.
SELECT o.order_id
FROM orders AS o
JOIN restaurants AS r
ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine = 'Italian'
ORDER BY o.order_time DESC;
-- Show every reward transaction with the reward's name instead of its ID.
SELECT rt.reward_id, r.name AS reward_name
FROM reward_transactions AS rt
JOIN rewards AS r
ON rt.reward_id = r.reward_id;
-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name AS restaurant_name, COUNT(m.item_id) AS item_count
FROM restaurants AS r
JOIN menu_items AS m
ON r.restaurant_id = m.restaurant_id
GROUP BY r.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT d.name AS driver_name, COUNT(o.order_id) AS order_count
FROM drivers AS d
JOIN orders AS o
ON d.driver_id = o.driver_id
GROUP BY d.name
ORDER BY order_count DESC;
-- Which reward has been used the most? Show its name.
SELECT r.name AS reward_name, COUNT(rt.reward_id) AS usage_count
FROM rewards AS r
JOIN reward_transactions AS rt
ON r.reward_id = rt.reward_id
GROUP BY r.name
ORDER BY usage_count DESC
LIMIT 1;
-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT r.name AS restaurant_name, ROUND(AVG(re.rating), 1) AS average_rating
FROM restaurants AS r
JOIN reviews AS re
ON r.restaurant_id = re.restaurant_id
GROUP BY r.name;
