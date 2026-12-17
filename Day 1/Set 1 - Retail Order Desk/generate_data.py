
import csv
import random
from datetime import datetime, timedelta


TOTAL_ORDERS = 50000
OUTPUT_FILE = "Data/orders.csv"

random.seed(42)

orders = []

start_date = datetime(2026, 12, 10, 0, 0, 0)


for i in range(1, TOTAL_ORDERS + 1):

    order_id = 100000 + i

    if i > 1 and i % 100 == 0:
        
        previous = orders[-1]

        customer_id = previous["customerId"]
        amount = previous["amount"]

        previous_time = datetime.strptime(
            previous["createdAt"],
            "%Y-%m-%d %H:%M:%S"
        )

        
        created_at = previous_time.replace(
            second=(previous_time.second + 1) % 60
        )

    else:
        customer_id = f"C{random.randint(1001, 5000)}"
        amount = random.randint(100, 10000)

        random_minutes = random.randint(0, 7 * 24 * 60)
        random_seconds = random.randint(0, 59)

        created_at = start_date + timedelta(
            minutes=random_minutes,
            seconds=random_seconds
        )

    orders.append({
        "orderId": order_id,
        "customerId": customer_id,
        "amount": amount,
        "createdAt": created_at.strftime("%Y-%m-%d %H:%M:%S")
    })



with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as file:

    fieldnames = [
        "orderId",
        "customerId",
        "amount",
        "createdAt"
    ]

    writer = csv.DictWriter(file, fieldnames=fieldnames)

    writer.writeheader()
    writer.writerows(orders)


print("=" * 45)
print("       RETAIL ORDER DATA GENERATOR")
print("=" * 45)

print(f"Total Orders Generated : {len(orders)}")
print(f"Output File            : {OUTPUT_FILE}")
print(f"Columns                : {', '.join(fieldnames)}")
print("Duplicate Orders       : Intentionally Included")
print("Status                 : SUCCESS")
print("=" * 45)
