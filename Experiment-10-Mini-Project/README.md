# Experiment 10: Integrated Retail Data Mini-Project

## Aim

Integrate database design, CSV data processing, relational loading, and
analytical SQL querying in a real-world retail application.

## Application Scenario

A retailer wants to analyze customer spending and category revenue. The project
loads order data from CSV, normalizes customers and categories into dimensions,
stores transactions in a fact table, and performs analytical queries.

## Database Design

- `mini_customers`: customer and city dimensions
- `mini_categories`: product category dimension
- `mini_orders`: sales fact table

## Setup

```bash
cd ../Experiment-01-PostgreSQL
./setup.sh

cd ../Experiment-10-Mini-Project
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

## Run

```bash
.venv/bin/python mini_project.py
```

## Integrated Flow

```text
CSV -> validation and transformation -> normalized PostgreSQL tables
     -> aggregate query -> customer ranking query -> console report
```

## Analytical Outputs

- Order count and revenue by category
- Customer city and total spending
- Customer spending rank using `RANK()`

## Result

The mini-project demonstrated an end-to-end data workflow from CSV extraction
through normalized database loading and analytical reporting.
