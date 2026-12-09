import csv
from pathlib import Path

import psycopg


BASE_DIR = Path(__file__).resolve().parent
CSV_PATH = BASE_DIR / "orders.csv"

connection = psycopg.connect(
    host="localhost",
    port=54329,
    dbname="datalab",
    user="datalab",
    password="datalab",
)

try:
    # Extract
    with CSV_PATH.open(newline="", encoding="utf-8") as source:
        rows = list(csv.DictReader(source))

    # Transform
    transformed = [
        (
            int(row["order_id"]),
            row["customer_name"].strip(),
            row["city"].strip().upper(),
            float(row["amount"]),
            row["order_date"],
        )
        for row in rows
    ]

    # Load
    with connection.cursor() as cursor:
        cursor.execute(
            """
            CREATE TABLE IF NOT EXISTS etl_orders (
                order_id INTEGER PRIMARY KEY,
                customer_name VARCHAR(100) NOT NULL,
                city VARCHAR(50) NOT NULL,
                amount NUMERIC(12, 2) NOT NULL,
                order_date DATE NOT NULL
            )
            """
        )
        cursor.execute("TRUNCATE TABLE etl_orders")
        cursor.executemany(
            """
            INSERT INTO etl_orders
                (order_id, customer_name, city, amount, order_date)
            VALUES (%s, %s, %s, %s, %s)
            """,
            transformed,
        )
    connection.commit()
    print(f"Loaded {len(transformed)} rows into etl_orders")
finally:
    connection.close()
