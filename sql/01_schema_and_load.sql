-- 01_schema_and_load.sql
-- Star-schema tables for Retail Sales & Revenue Performance

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_customers;
DROP TABLE IF EXISTS dim_products;

CREATE TABLE dim_customers (
    customer_id TEXT PRIMARY KEY,
    customer_segment TEXT NOT NULL,
    home_region TEXT NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE dim_products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    unit_price REAL NOT NULL,
    unit_cost REAL NOT NULL
);

CREATE TABLE fact_sales (
    transaction_id TEXT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    region TEXT NOT NULL,
    category TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price REAL NOT NULL,
    discount_pct REAL NOT NULL,
    net_revenue REAL NOT NULL,
    profit REAL NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES dim_customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_products(product_id)
);

CREATE INDEX idx_fact_order_date ON fact_sales(order_date);
CREATE INDEX idx_fact_region ON fact_sales(region);
CREATE INDEX idx_fact_category ON fact_sales(category);
CREATE INDEX idx_fact_customer ON fact_sales(customer_id);
