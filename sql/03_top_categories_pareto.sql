-- 03_top_categories_pareto.sql
-- Ranks product categories by revenue and computes revenue share & cumulative Pareto % using JOINs, CTEs, and window functions

WITH category_summary AS (
    SELECT
        p.category,
        COUNT(DISTINCT f.transaction_id) AS total_orders,
        SUM(f.quantity) AS total_units,
        ROUND(SUM(f.net_revenue), 2) AS total_revenue,
        ROUND(SUM(f.profit), 2) AS total_profit
    FROM fact_sales f
    JOIN dim_products p ON f.product_id = p.product_id
    GROUP BY p.category
),
pareto AS (
    SELECT
        category,
        total_orders,
        total_units,
        total_revenue,
        total_profit,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
        ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER (), 2) AS revenue_share_pct,
        ROUND(
            SUM(total_revenue) OVER (
                ORDER BY total_revenue DESC
                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
            ) * 100.0 / SUM(total_revenue) OVER (),
            2
        ) AS cumulative_revenue_pct
    FROM category_summary
)
SELECT *
FROM pareto
ORDER BY revenue_rank;
