-- 04_repeat_customer_trends.sql
-- Tracks monthly New vs. Repeat customer orders and revenue share using CTEs & window functions

WITH customer_orders AS (
    SELECT
        f.transaction_id,
        f.order_date,
        strftime('%Y-%m', f.order_date) AS year_month,
        f.customer_id,
        c.customer_segment,
        f.net_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY f.customer_id
            ORDER BY f.order_date, f.transaction_id
        ) AS order_sequence
    FROM fact_sales f
    JOIN dim_customers c ON f.customer_id = c.customer_id
),
classified_orders AS (
    SELECT
        year_month,
        transaction_id,
        customer_id,
        net_revenue,
        CASE WHEN order_sequence = 1 THEN 'New' ELSE 'Repeat' END AS customer_type
    FROM customer_orders
)
SELECT
    year_month,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN customer_type = 'New' THEN 1 ELSE 0 END) AS new_orders,
    SUM(CASE WHEN customer_type = 'Repeat' THEN 1 ELSE 0 END) AS repeat_orders,
    ROUND(
        SUM(CASE WHEN customer_type = 'Repeat' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS repeat_order_rate_pct,
    ROUND(SUM(CASE WHEN customer_type = 'Repeat' THEN net_revenue ELSE 0 END), 2) AS repeat_revenue,
    ROUND(
        SUM(CASE WHEN customer_type = 'Repeat' THEN net_revenue ELSE 0 END) * 100.0 / SUM(net_revenue),
        2
    ) AS repeat_revenue_share_pct
FROM classified_orders
GROUP BY year_month
ORDER BY year_month;
