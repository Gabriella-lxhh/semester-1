-- Question 1
SELECT COUNT(*)
FROM restaurants;

-- Question 2
SELECT MAX(price), MIN(price)
FROM menu_items;

-- Question 3
SELECT ROUND(AVG(rating), 2) AS average_rating
FROM reviews;

-- Question 4
SELECT COUNT(*)
FROM menu_items
WHERE is_vegetarian = 1;

-- Question 5
SELECT SUM(delivery_fee)
FROM orders;

-- Question 6
SELECT COUNT(*)
FROM orders
WHERE order_time LIKE '2026-11-%';

-- Question 7
SELECT COUNT(*), COUNT(phone)
FROM customers;

-- The difference is the number of customers
-- who have not provided a phone number.

-- Question 8
SELECT COUNT(DISTINCT cuisine)
FROM restaurants;
