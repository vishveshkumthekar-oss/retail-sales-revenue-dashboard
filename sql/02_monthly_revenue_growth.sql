-- 02_monthly_revenue_growth.sql
-- Measures monthly revenue, order volume, MoM growth %, and YoY growth % using CTEs & window functions

WITH monthly_metrics AS (
    SELECT
        strftime('%Y-%m', order_date) AS year_month,
        COUNT(DISTINCT transaction_id) AS total_orders,
        SUM(quantity) AS total_units,
        ROUND(SUM(net_revenue), 2) AS total_revenue,
        ROUND(SUM(profit), 2) AS total_profit
    FROM fact_sales
    GROUP BY strftime('%Y-%m', order_date)
),
growth_calc AS (
    SELECT
        year_month,
        total_orders,
        total_units,
        total_revenue,
        total_profit,
        LAG(total_revenue, 1) OVER (ORDER BY year_month) AS prev_month_revenue,
        LAG(total_revenue, 12) OVER (ORDER BY year_month) AS prev_year_revenue
    FROM monthly_metrics
)
SELECT
    year_month,
    total_orders,
    total_units,
    total_revenue,
    total_profit,
    ROUND(
        CASE
            WHEN prev_month_revenue IS NULL OR prev_month_revenue = 0 THEN NULL
            ELSE ((total_revenue - prev_month_revenue) * 100.0 / prev_month_revenue)
        END, 2
    ) AS mom_growth_pct,
    ROUND(
        CASE
            WHEN prev_year_revenue IS NULL OR prev_year_revenue = 0 THEN NULL
            ELSE ((total_revenue - prev_year_revenue) * 100.0 / prev_year_revenue)
        END, 2
    ) AS yoy_growth_pct
FROM growth_calc
ORDER BY year_month;
