
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine;


SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id;


SELECT restaurant_id, AVG(price) AS avg_price
FROM menu_items
GROUP BY restaurant_id;


SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id
ORDER BY item_count DESC, restaurant_id
LIMIT 1;

SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status;


SELECT driver_id, COUNT(*) AS order_count
FROM orders
GROUP BY driver_id
ORDER BY driver_id;


SELECT restaurant_id,
       COUNT(*) AS total_orders,
       COUNT(driver_id) AS orders_with_driver
FROM orders
GROUP BY restaurant_id;


SELECT cuisine,
       COUNT(*) AS restaurant_count,
       GROUP_CONCAT(name, ', ') AS restaurant_names
FROM restaurants
GROUP BY cuisine;