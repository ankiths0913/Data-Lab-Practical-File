-- Experiment 2: Joins, aggregates, subqueries, and analytical functions

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    sale_date DATE NOT NULL
);

INSERT INTO customers VALUES
    (1, 'Aarav Sharma', 'Mumbai'),
    (2, 'Diya Patel', 'Pune'),
    (3, 'Kabir Singh', 'Delhi'),
    (4, 'Meera Nair', 'Bengaluru');

INSERT INTO products VALUES
    (101, 'Laptop', 'Electronics', 60000),
    (102, 'Mouse', 'Accessories', 800),
    (103, 'Keyboard', 'Accessories', 2500),
    (104, 'Monitor', 'Electronics', 15000);

INSERT INTO sales VALUES
    (1, 1, 101, 1, '2026-01-05'),
    (2, 1, 102, 2, '2026-01-10'),
    (3, 2, 103, 1, '2026-01-12'),
    (4, 2, 104, 2, '2026-02-03'),
    (5, 3, 102, 3, '2026-02-08'),
    (6, 4, 101, 1, '2026-02-15');

-- Inner join: detailed sales
SELECT s.sale_id, c.customer_name, p.product_name,
       s.quantity, p.unit_price,
       s.quantity * p.unit_price AS line_total
FROM sales s
JOIN customers c ON c.customer_id = s.customer_id
JOIN products p ON p.product_id = s.product_id
ORDER BY s.sale_id;

-- Aggregate: revenue by category
SELECT p.category,
       SUM(s.quantity * p.unit_price) AS revenue,
       COUNT(*) AS number_of_sales
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Subquery: customers whose spending exceeds the overall average customer spending
SELECT c.customer_name, customer_totals.total_spent
FROM (
    SELECT s.customer_id,
           SUM(s.quantity * p.unit_price) AS total_spent
    FROM sales s
    JOIN products p ON p.product_id = s.product_id
    GROUP BY s.customer_id
) AS customer_totals
JOIN customers c ON c.customer_id = customer_totals.customer_id
WHERE customer_totals.total_spent >
      (SELECT AVG(customer_spending)
       FROM (
           SELECT SUM(s.quantity * p.unit_price) AS customer_spending
           FROM sales s
           JOIN products p ON p.product_id = s.product_id
           GROUP BY s.customer_id
       ) AS spending);

-- Analytical function: rank customers by spending
SELECT customer_name,
       total_spent,
       RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM (
    SELECT c.customer_name,
           SUM(s.quantity * p.unit_price) AS total_spent
    FROM customers c
    JOIN sales s ON s.customer_id = c.customer_id
    JOIN products p ON p.product_id = s.product_id
    GROUP BY c.customer_name
) AS ranked_customers
ORDER BY spending_rank;

-- Analytical function: running monthly revenue
WITH monthly_revenue AS (
    SELECT DATE_TRUNC('month', s.sale_date)::DATE AS month,
           SUM(s.quantity * p.unit_price) AS revenue
    FROM sales s
    JOIN products p ON p.product_id = s.product_id
    GROUP BY DATE_TRUNC('month', s.sale_date)
)
SELECT month,
       revenue,
       SUM(revenue) OVER (ORDER BY month
                          ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_revenue
FROM monthly_revenue
ORDER BY month;
