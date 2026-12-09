# Experiment 7: CSV to Relational Table ETL Pipeline

## Aim

Extract order records from a CSV file, transform names and city values, and load
the normalized records into a PostgreSQL table.

## Pipeline

```text
orders.csv -> Python extract -> Python transform -> PostgreSQL load
```

## Setup

Start PostgreSQL and install the Python PostgreSQL driver:

```bash
cd ../Experiment-01-PostgreSQL
./setup.sh

cd ../Experiment-07-ETL-Pipeline
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

## Run

```bash
.venv/bin/python etl_pipeline.py

docker exec datalab-postgres psql -U datalab -d datalab \
  -c "SELECT * FROM etl_orders ORDER BY order_id;"
```

## Transformations

- Parses CSV fields
- Converts order IDs and amounts to numeric types
- Trims customer names
- Converts city names to uppercase
- Replaces the destination table contents with the extracted data

## Result

The pipeline loaded all CSV order records into the `etl_orders` PostgreSQL table.
