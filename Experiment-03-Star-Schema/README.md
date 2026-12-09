# Experiment 3: Simple Retail Sales Star Schema

## Aim

Design and implement a simple data warehouse star schema for a retail business
case study using a central fact table and conformed dimensions.

## Business Case

A retail chain wants to analyze sales across products, customers, stores,
time periods, and regions. The fact table stores measurable sales transactions;
dimensions provide descriptive analysis attributes.

## Schema

```text
        dim_date
            |
dim_customer - fact_sales - dim_product
            |
        dim_store
```

- **Fact table:** `fact_sales`
- **Measures:** quantity, unit price, discount, and sales amount
- **Dimensions:** date, customer, product, and store

## Run

Use PostgreSQL from Experiment 1:

```bash
docker cp star_schema.sql datalab-postgres:/tmp/star_schema.sql
docker exec datalab-postgres \
  psql -U datalab -d datalab -v ON_ERROR_STOP=1 -f /tmp/star_schema.sql
```

## Analysis Demonstrated

- Revenue and units sold by product category
- Monthly revenue grouped by store region

## Result

A four-dimension retail star schema was created and used to answer
category-level and time-region analytical queries.
