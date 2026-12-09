-- Experiment 3: Retail sales star schema

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_store;
DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_date (
    date_key INTEGER PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    year INTEGER NOT NULL,
    quarter INTEGER NOT NULL,
    month INTEGER NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    day_name VARCHAR(20) NOT NULL
);

CREATE TABLE dim_customer (
    customer_key INTEGER PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    customer_segment VARCHAR(30) NOT NULL
);

CREATE TABLE dim_product (
    product_key INTEGER PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL
);

CREATE TABLE dim_store (
    store_key INTEGER PRIMARY KEY,
    store_id VARCHAR(20) NOT NULL UNIQUE,
    store_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(30) NOT NULL
);

CREATE TABLE fact_sales (
    sales_key BIGSERIAL PRIMARY KEY,
    date_key INTEGER NOT NULL REFERENCES dim_date(date_key),
    customer_key INTEGER NOT NULL REFERENCES dim_customer(customer_key),
    product_key INTEGER NOT NULL REFERENCES dim_product(product_key),
    store_key INTEGER NOT NULL REFERENCES dim_store(store_key),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(10, 2) NOT NULL DEFAULT 0,
    sales_amount NUMERIC(12, 2) NOT NULL
);

INSERT INTO dim_date (date_key, full_date, year, quarter, month, month_name, day_name)
VALUES
    (20260105, DATE '2026-01-05', 2026, 1, 1, 'January', 'Monday'),
    (20260112, DATE '2026-01-12', 2026, 1, 1, 'January', 'Monday'),
    (20260203, DATE '2026-02-03', 2026, 1, 2, 'February', 'Tuesday');

INSERT INTO dim_customer VALUES
    (1, 'C-001', 'Aarav Sharma', 'Mumbai', 'Consumer'),
    (2, 'C-002', 'Diya Patel', 'Pune', 'Corporate');

INSERT INTO dim_product VALUES
    (1, 'P-101', 'Laptop', 'Electronics', 'Nova'),
    (2, 'P-102', 'Wireless Mouse', 'Accessories', 'Nova');

INSERT INTO dim_store VALUES
    (1, 'S-001', 'Central Mumbai', 'Mumbai', 'West'),
    (2, 'S-002', 'Tech Pune', 'Pune', 'West');

INSERT INTO fact_sales
    (date_key, customer_key, product_key, store_key, quantity, unit_price, discount, sales_amount)
VALUES
    (20260105, 1, 1, 1, 2, 60000, 3000, 117000),
    (20260112, 2, 2, 2, 5, 800, 200, 3800),
    (20260203, 2, 1, 2, 1, 60000, 5000, 55000);

-- Analytical view: sales by product category
SELECT p.category,
       SUM(f.quantity) AS units_sold,
       SUM(f.sales_amount) AS revenue
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY p.category
ORDER BY revenue DESC;

-- Analytical view: monthly sales by region
SELECT d.year,
       d.month_name,
       s.region,
       SUM(f.sales_amount) AS revenue
FROM fact_sales f
JOIN dim_date d ON d.date_key = f.date_key
JOIN dim_store s ON s.store_key = f.store_key
GROUP BY d.year, d.month_name, d.month, s.region
ORDER BY d.year, d.month, s.region;
