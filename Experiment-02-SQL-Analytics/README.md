# Experiment 2: SQL Joins, Aggregates, Subqueries, and Analytical Functions

## Aim

Use SQL to retrieve and analyze relational sales data by combining tables,
aggregating values, filtering through subqueries, and calculating rankings
and running totals.

## Database Objects

- `customers`: customer identity and city
- `products`: product catalog and unit prices
- `sales`: quantity and date for each transaction

## Setup

Start PostgreSQL using the Experiment 1 setup script, then execute:

```bash
cd ../Experiment-01-PostgreSQL
./setup.sh

cd ../Experiment-02-SQL-Analytics
docker cp advanced_sql.sql datalab-postgres:/tmp/advanced_sql.sql
docker exec datalab-postgres \
  psql -U datalab -d datalab -f /tmp/advanced_sql.sql
```

## Concepts Demonstrated

| Concept | SQL feature |
|---|---|
| Join | `JOIN` across customers, products, and sales |
| Aggregate | `SUM`, `COUNT`, `GROUP BY`, `ORDER BY` |
| Subquery | nested customer spending comparison |
| Analytical function | `RANK()` |
| Window aggregate | running `SUM()` using `OVER` |

## Result

The script builds a sample sales schema and produces detailed sales,
category revenue, above-average customer spending, customer ranks, and
month-by-month running revenue.
