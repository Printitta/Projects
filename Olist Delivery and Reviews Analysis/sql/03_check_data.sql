-- Checks the load and shows the data problems to handle before analysis.

USE olist;

-- 1. Row counts: did every row from the CSV files get into the database?
WITH counts AS (
    SELECT
        'customers' AS table_name,
        COUNT(*)    AS loaded,
        99441       AS expected
    FROM customers
    UNION ALL
    SELECT
        'sellers',
        COUNT(*),
        3095
    FROM sellers
    UNION ALL
    SELECT
        'category_translation',
        COUNT(*),
        71
    FROM category_translation
    UNION ALL
    SELECT
        'products',
        COUNT(*),
        32951
    FROM products
    UNION ALL
    SELECT
        'orders',
        COUNT(*),
        99441
    FROM orders
    UNION ALL
    SELECT
        'order_items',
        COUNT(*),
        112650
    FROM order_items
    UNION ALL
    SELECT
        'order_payments',
        COUNT(*),
        103886
    FROM order_payments
    UNION ALL
    SELECT
        'order_reviews',
        COUNT(*),
        99224
    FROM order_reviews
    UNION ALL
    SELECT
        'geolocation',
        COUNT(*),
        1000163
    FROM geolocation
)
SELECT
    table_name,
    loaded,
    expected,
    IF(loaded = expected, 'OK', 'CHECK') AS status
FROM counts;

-- 2. Order status, and delivered orders with no delivery date.
SELECT
    order_status,
    COUNT(*)                  AS orders,
    SUM(delivered_at IS NULL) AS no_delivery_date
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- 3. Orders with more than one review.
SELECT
    COUNT(*) AS orders_with_repeat_reviews
FROM (
    SELECT
        order_id
    FROM order_reviews
    GROUP BY order_id
    HAVING COUNT(*) > 1
) AS r;

-- 4. Categories with no English translation (NULL = category missing).
SELECT
    p.category_name,
    COUNT(*) AS products
FROM products AS p
LEFT JOIN category_translation AS t USING (category_name)
WHERE t.category_name IS NULL
GROUP BY p.category_name;

-- 5. Dates in an impossible order.
SELECT
    SUM(handed_to_carrier_at < purchased_at) AS carrier_before_purchase,
    SUM(delivered_at < handed_to_carrier_at) AS delivered_before_carrier
FROM orders;
