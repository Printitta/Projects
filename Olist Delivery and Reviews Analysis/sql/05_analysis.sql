-- Answers to the six project questions.

USE olist;

-- Q1. How does lateness relate to review scores?
SELECT
    CASE
        WHEN days_late <= 0 THEN '1. On time or early'
        WHEN days_late <= 3 THEN '2. 1-3 days late'
        WHEN days_late <= 7 THEN '3. 4-7 days late'
        ELSE '4. 8+ days late'
    END AS delivery,
    COUNT(*) AS reviewed_orders,
    ROUND(AVG(review_score), 2) AS avg_review,
    ROUND(100 * AVG(review_score <= 2), 1) AS low_review_pct
FROM order_summary
WHERE review_score IS NOT NULL
GROUP BY delivery
ORDER BY delivery;

-- Q2a. Which customer states have the highest late rate? (300+ orders)
-- 300+ is a baseline: at the overall 6.8% late rate, the margin is about ±3 points (95% confidence).
-- It varies by state. Higher late rates have wider margins, e.g. about ±4 points for AL (21.4%, 397 orders).
SELECT
    customer_state,
    COUNT(*) AS orders,
    SUM(is_late) AS late_orders,
    ROUND(100 * AVG(is_late), 1) AS late_pct,
    RANK() OVER (ORDER BY AVG(is_late) DESC) AS late_rank
FROM order_summary
GROUP BY customer_state
HAVING orders >= 300
ORDER BY late_rank;

-- Q2b. Which routes have the most late orders? (single-seller orders, 300+ orders)
-- Same baseline as the states, so the margin also varies by route.
SELECT
    seller_state,
    customer_state,
    COUNT(*) AS orders,
    SUM(is_late) AS late_orders,
    ROUND(100 * AVG(is_late), 1) AS late_pct,
    SUM(IF(is_late, item_value, 0)) AS late_value
FROM order_summary
WHERE seller_count = 1
GROUP BY seller_state, customer_state
HAVING orders >= 300
ORDER BY late_orders DESC
LIMIT 10;

-- Q3. Did the seller miss the handover deadline on late orders?
-- "Handed over on time" points to the carrier or an estimate that was too short.
SELECT
    CASE seller_missed_deadline
        WHEN 1 THEN 'Seller handed over late'
        WHEN 0 THEN 'Seller handed over on time'
        ELSE 'Unknown'
    END AS handover,
    COUNT(*) AS late_orders,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_late_orders
FROM order_summary
WHERE is_late = 1 AND seller_count = 1
GROUP BY handover
ORDER BY late_orders DESC;

-- Q4. Which sellers have the most late orders after a missed deadline? (single-seller orders, 50+ orders)
-- 50+ is a tested judgment call. It covers 75% of single-seller orders. Lowering it to 20 does not
-- change the top 10, while raising it to 100 drops a seller with 72 orders and 30.6% late.
-- At 50 orders the baseline margin is about ±7 points, and wider for sellers with higher late rates.
-- Ranked by late orders where the seller also missed the handover deadline.
-- The all_late columns cover every late order, whoever caused the delay.
WITH seller_stats AS (
    SELECT
        seller_id,
        seller_state,
        COUNT(*) AS orders,
        SUM(is_late) AS all_late_orders,
        SUM(is_late = 1 AND seller_missed_deadline = 1) AS late_after_missed_deadline,
        ROUND(AVG(review_score), 2) AS avg_review
    FROM order_summary
    WHERE seller_count = 1
    GROUP BY seller_id, seller_state
    HAVING orders >= 50
)
SELECT
    RANK() OVER (ORDER BY late_after_missed_deadline DESC) AS seller_rank,
    seller_stats.*,
    ROUND(100 * all_late_orders / orders, 1) AS all_late_pct
FROM seller_stats
ORDER BY seller_rank, seller_id
LIMIT 10;

-- Q5. How much order value was delivered late?
-- This is the value of affected orders, not money lost.
SELECT
    SUM(item_value) AS total_value,
    SUM(IF(is_late, item_value, 0)) AS late_value,
    ROUND(100 * SUM(IF(is_late, item_value, 0)) / SUM(item_value), 1) AS late_value_pct
FROM order_summary;

-- Q6. Which categories get low reviews even when delivered on time? (400+ orders)
-- 400+ is a baseline: at the overall 9.3% low-review rate for on-time orders, the margin is about
-- ±3 points. It needs more orders than the states because 9.3% is higher than the 6.8% late rate.
-- A review covers the whole order, so an order with two categories counts in both.
-- Products with no category recorded are left out (1,282 on-time reviewed orders).
-- DISTINCT keeps each order once per category, even if it has several items from it.
-- COALESCE uses the English name, then the Portuguese name, then 'unknown'.
WITH order_categories AS (
    SELECT DISTINCT
        oi.order_id,
        COALESCE(t.category_name_english, p.category_name, 'unknown') AS category
    FROM order_items AS oi
    JOIN products AS p USING (product_id)
    LEFT JOIN category_translation AS t USING (category_name)
)
SELECT
    c.category,
    COUNT(*) AS orders,
    ROUND(AVG(s.review_score), 2) AS avg_review,
    ROUND(100 * AVG(s.review_score <= 2), 1) AS low_review_pct
FROM order_summary AS s
JOIN order_categories AS c USING (order_id)
WHERE s.is_late = 0
  AND s.review_score IS NOT NULL
  AND c.category <> 'unknown'
GROUP BY c.category
HAVING orders >= 400
ORDER BY AVG(s.review_score <= 2) DESC, c.category;
