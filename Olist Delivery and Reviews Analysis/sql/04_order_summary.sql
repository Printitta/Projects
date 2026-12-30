-- Builds order_summary: one row per delivered order. Use it for analysis and visualization.
-- Items and reviews are reduced to one row per order BEFORE joining, so nothing is counted twice.

USE olist;

DROP TABLE IF EXISTS order_summary;

CREATE TABLE order_summary (PRIMARY KEY (order_id)) AS
WITH items AS (
    SELECT
        order_id,
        COUNT(*)                  AS item_count,
        COUNT(DISTINCT seller_id) AS seller_count,
        MIN(seller_id)            AS seller_id,       -- used only when seller_count = 1
        MAX(shipping_limit_at)    AS shipping_limit_at,
        SUM(price)                AS item_value,
        SUM(freight_value)        AS freight_value
    FROM order_items
    GROUP BY order_id
),
latest_review AS (
    SELECT
        order_id,
        review_score,
        ROW_NUMBER() OVER (
            PARTITION BY order_id ORDER BY answered_at DESC, review_id
        ) AS review_rank
    FROM order_reviews
)
SELECT
    o.order_id,
    c.customer_unique_id,
    c.state AS customer_state,
    IF(i.seller_count = 1, i.seller_id, NULL) AS seller_id,
    IF(i.seller_count = 1, s.state, NULL)     AS seller_state,
    o.purchased_at,
    o.handed_to_carrier_at,
    i.shipping_limit_at,
    o.delivered_at,
    o.estimated_delivery_date,
    DATEDIFF(o.delivered_at, o.estimated_delivery_date)     AS days_late,  -- negative = early
    DATEDIFF(o.delivered_at, o.estimated_delivery_date) > 0 AS is_late,
    o.handed_to_carrier_at > i.shipping_limit_at            AS seller_missed_deadline,
    i.item_count,
    i.seller_count,
    i.item_value,
    i.freight_value,
    r.review_score
FROM orders AS o
JOIN customers AS c USING (customer_id)
JOIN items AS i USING (order_id)
JOIN sellers AS s ON s.seller_id = i.seller_id
LEFT JOIN latest_review AS r ON r.order_id = o.order_id AND r.review_rank = 1
WHERE o.order_status = 'delivered'
  AND o.delivered_at IS NOT NULL;

SELECT COUNT(*) AS delivered_orders, ROUND(100 * AVG(is_late), 1) AS late_pct
FROM order_summary;
