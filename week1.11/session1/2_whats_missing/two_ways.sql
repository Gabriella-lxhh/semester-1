-- Email 1
SELECT m.restaurant_id, m.name
FROM menu_items m
WHERE m.item_id NOT IN 
(SELECT oi.item_id FROM order_items oi
WHERE oi.item_id IS NOT NULL);

-- Email 2
SELECT o.order_id, o.customer_id
FROm orders o
WHERE o.order_id NOT IN(SELECT r.order_id FROM reviews r
WHERE r.order_id Is NOT NULL);