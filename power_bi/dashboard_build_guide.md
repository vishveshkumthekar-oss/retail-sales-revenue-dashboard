# Power BI Desktop Build Guide

1. **Load Data**: Open Power BI Desktop -> *Get Data* -> *Text/CSV* -> select `data/raw_retail_transactions.csv` (or connect directly to `data/clean_retail_transactions.csv`, `data/dim_customers.csv`, and `data/dim_products.csv`).
2. **Apply Power Query Cleaning**: Open *Transform Data* -> *Advanced Editor* -> paste `power_bi/power_query_cleaning.m`.
3. **Model Relationships**:
   - `fact_sales[customer_id]` -> `dim_customers[customer_id]` (Many-to-One)
   - `fact_sales[product_id]` -> `dim_products[product_id]` (Many-to-One)
   - Create a `Calendar` date table (`CALENDARAUTO()`) linked to `fact_sales[order_date]`.
4. **Add DAX Measures**: Create a `_Measures` table and paste the measures from `power_bi/dax_measures.dax`.
5. **Configure Visuals & Drill-Through**:
   - Top row: 4 KPI cards (`Total Revenue`, `Total Orders`, `Average Order Value`, `Repeat Customer Rate %`).
   - Middle: Monthly Revenue & MoM Growth % combo chart + Category Revenue Pareto bar chart.
   - Bottom: Regional Performance matrix + Repeat vs. New Customer trend area chart.
   - Add **Drill-Through** filters on a *Category & Region Detail* page for `region`, `category`, and `Year-Month`.
