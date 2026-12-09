import csv
from pathlib import Path

import psycopg


BASE_DIR = Path(__file__).resolve().parent
CSV_PATH = BASE_DIR / "orders.csv"
SCHEMA_PATH = BASE_DIR / "schema.sql"

connection = psycopg.connect(
    host="localhost",
    port=54329,
    dbname="datalab",
    user="datalab",
    password="datalab",
)

try:
    with connection.cursor() as cursor:
        cursor.execute(SCHEMA_PATH.read_text(encoding="utf-8"))

        with CSV_PATH.open(newline="", encoding="utf-8") as source:
            rows = list(csv.DictReader(source))

        for row in rows:
            cursor.execute(
                """
                INSERT INTO mini_customers (customer_name, city)
                VALUES (%s, %s)
                ON CONFLICT (customer_name) DO NOTHING
                """,
                (row["customer_name"].strip(), row["city"].strip()),
            )
            cursor.execute(
                """
                INSERT INTO mini_categories (category_name)
                VALUES (%s)
                ON CONFLICT (category_name) DO NOTHING
                """,
                (row["category"].strip(),),
            )
            cursor.execute(
                """
                INSERT INTO mini_orders
                    (order_id, customer_id, category_id, amount, order_date)
                SELECT %s, c.customer_id, g.category_id, %s, %s
                FROM mini_customers c
                CROSS JOIN mini_categories g
                WHERE c.customer_name = %s
                  AND g.category_name = %s
                ON CONFLICT (order_id) DO UPDATE
                SET customer_id = EXCLUDED.customer_id,
                    category_id = EXCLUDED.category_id,
                    amount = EXCLUDED.amount,
                    order_date = EXCLUDED.order_date
                """,
                (
                    int(row["order_id"]),
                    float(row["amount"]),
                    row["order_date"],
                    row["customer_name"].strip(),
                    row["category"].strip(),
                ),
            )

        cursor.execute(
            """
            SELECT g.category_name,
                   COUNT(*) AS order_count,
                   SUM(o.amount) AS revenue
            FROM mini_orders o
            JOIN mini_categories g ON g.category_id = o.category_id
            GROUP BY g.category_name
            ORDER BY revenue DESC
            """
        )
        category_report = cursor.fetchall()

        cursor.execute(
            """
            SELECT c.customer_name,
                   c.city,
                   SUM(o.amount) AS total_spent,
                   RANK() OVER (ORDER BY SUM(o.amount) DESC) AS spending_rank
            FROM mini_orders o
            JOIN mini_customers c ON c.customer_id = o.customer_id
            GROUP BY c.customer_name, c.city
            ORDER BY spending_rank
            """
        )
        customer_report = cursor.fetchall()

    connection.commit()

    print("Category analysis:")
    for category, order_count, revenue in category_report:
        print(f"{category}: {order_count} orders, revenue={revenue}")

    print("\nCustomer analysis:")
    for customer, city, total_spent, rank in customer_report:
        print(f"{rank}. {customer} ({city}): {total_spent}")
finally:
    connection.close()
