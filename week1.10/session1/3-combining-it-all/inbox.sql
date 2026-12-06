SELECT driver_id, COUNT(*) AS order_count
FROM orders
WHERE driver_id IS NOT NULL
GROUP BY driver_id
ORDER BY order_count DESC, driver_id
LIMIT 1;
-- The highest number of orders assigned to a single driver was 94， for driver 17.

-- Email 1: Delivery fees
SELECT ROUND(AVG(delivery_fee), 2) AS average_delivery_fee
FROM orders;
-- The average delivery fee across all orders is £2.37.


-- Email 2: Missing phone numbers
SELECT COUNT(*) AS customers_without_phone
FROM customers
WHERE phone IS NULL;
-- __56_ customers have no phone number on file.

-- Email 3: Cuisines
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
ORDER BY restaurant_count, cuisine;

-- Indian and Italian have four restaurants each, while American, Caribbean, Chinese, Greek, Japanese, Korean, Lebanese, Mexican, Thai, Turkish, and Vietnamese have two each.

-- Email 4: Orders waiting for a driver
SELECT COUNT(*) AS orders_without_driver
FROM orders
WHERE driver_id IS NULL;
-- _51_ orders do not have a driver assigned yet.

-- Email 5: Our busiest restaurant
SELECT restaurant_id, COUNT(*) AS order_count
FROM orders
GROUP BY restaurant_id
ORDER BY order_count DESC, restaurant_id
LIMIT 1;
-- Restaurant __1_ had the most orders, with _200__.

-- Email 6: Driver workload
SELECT driver_id, COUNT(*) AS delivered_order_count
FROM orders
WHERE driver_id IS NOT NULL
  AND LOWER(status) = 'delivered'
GROUP BY driver_id
ORDER BY delivered_order_count DESC, driver_id
LIMIT 1;
-- Driver _17__ delivered the most orders, with _87__.

-- Email 7: Star ratings
SELECT rating, COUNT(*) AS review_count
FROM reviews
WHERE rating BETWEEN 1 AND 5
GROUP BY rating
ORDER BY review_count DESC, rating
LIMIT 1;
-- The most common rating was __5_ stars, with _158__ reviews.

-- Email 8: Popular cuisines
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
HAVING COUNT(*) > 3
ORDER BY restaurant_count DESC, cuisine;

-- The cuisines with more than three restaurants are Indian and Italian, with four restaurants each.

-- Email 9: Empty menus
WITH menu_counts AS (
    SELECT r.restaurant_id, r.name, COUNT(m.item_id) AS item_count
    FROM restaurants AS r
    LEFT JOIN menu_items AS m ON m.restaurant_id = r.restaurant_id
    GROUP BY r.restaurant_id, r.name
)
SELECT restaurant_id, name, item_count
FROM menu_counts
WHERE item_count = (SELECT MIN(item_count) FROM menu_counts)
ORDER BY restaurant_id;
-- The smallest menu has __8_ items, and the restaurant(s) with that count are _restaurants 5, 10, 11, 13, 14, 18, 21, 23, and 26__.

-- Email 10: Referrals
WITH referral_counts AS (
    SELECT referred_by AS referrer_id, COUNT(*) AS referral_count
    FROM customers
    WHERE referred_by IS NOT NULL
    GROUP BY referred_by
)
SELECT c.customer_id, c.name, rc.referral_count
FROM referral_counts AS rc
JOIN customers AS c ON c.customer_id = rc.referrer_id
WHERE rc.referral_count = (SELECT MAX(referral_count) FROM referral_counts)
ORDER BY c.customer_id;
-- Each customer can have at most one recorded referrer, and _Fatima Green and Poppy Fischer__ referred the most customers, with _2 each__.