# Retail Sales & Revenue Performance Dashboard

An end-to-end data analytics project built with **Excel, Power Query, SQL (SQLite), and Power BI (DAX)** analyzing **52,480 raw retail transactions** (51,200 cleaned orders) across 4 regions, 6 product lines, and 24 months (Jan 2024 – Dec 2025).

![Dashboard Overview](images/dashboard_overview.png)

## Key Verified Insights
- **Total Net Revenue**: $11,625,506.32 across **51,200** orders and **8,318** unique customers (AOV: **$227.06**).
- **Top 3 Categories**: **Electronics**, **Home & Kitchen**, and **Apparel** together drive **80.6%** of total revenue.
- **Repeat Customer Retention**: Repeat customers account for **83.8%** of all orders and **83.8%** of total revenue, rising steadily across 2024–2025.
- **Peak Seasonality**: **2025-12** recorded the highest monthly revenue at **$780,074.57**.

## Project Structure
- `data/raw_retail_transactions.csv` — 52,480 raw messy rows (1,280 duplicates, mixed date formats, inconsistent region casing, missing discounts)
- `data/clean_retail_transactions.csv` — 51,200 standardized rows
- `data/dim_customers.csv` & `data/dim_products.csv` — Star-schema dimension tables
- `data/retail_sales.db` — Pre-built SQLite database ready to query
- `sql/` — SQL scripts using JOINs, CTEs, and Window Functions (`LAG`, `RANK`, `SUM() OVER`, `ROW_NUMBER`)
- `power_bi/` — Power Query M cleaning script, DAX measures library, and Power BI Desktop build guide
- `excel/retail_sales_executive_summary.xlsx` — Formatted multi-tab Excel workbook with formulas and charts

## Resume-Ready Bullets
- Cleaned and standardized **52,480** raw transaction rows (producing **51,200** clean records) in Excel and Power Query by removing **1,280** duplicates, unifying 3 date formats, and imputing missing discount values.
- Wrote SQL queries using joins, CTEs, and window functions (`LAG`, `RANK`, `ROW_NUMBER`) to measure monthly revenue growth, top-performing categories, and repeat-customer trends (**83.8%** repeat order rate).
- Built an interactive Power BI dashboard with DAX measures and drill-through filters for region, product line, and time period, surfacing the top 3 categories (**Electronics, Home & Kitchen, Apparel**) driving **80.6%** of total revenue.
