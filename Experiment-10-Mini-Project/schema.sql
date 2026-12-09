DROP TABLE IF EXISTS mini_orders;
DROP TABLE IF EXISTS mini_customers;
DROP TABLE IF EXISTS mini_categories;

CREATE TABLE mini_customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE mini_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE mini_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES mini_customers(customer_id),
    category_id INTEGER NOT NULL REFERENCES mini_categories(category_id),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    order_date DATE NOT NULL
);
