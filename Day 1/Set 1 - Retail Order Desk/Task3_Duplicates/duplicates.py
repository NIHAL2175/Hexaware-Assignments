
import csv
from collections import defaultdict

DATA_FILE = "Data/orders.csv"


def load_orders():
    orders = []

    with open(DATA_FILE, "r", newline="", encoding="utf-8") as file:
        reader = csv.DictReader(file)

        for row in reader:
            row["amount"] = int(row["amount"])
            orders.append(row)

    return orders


def detect_duplicates(orders):
    seen = set()
    duplicates = []
    groups = defaultdict(list)

    for order in orders:
        minute = order["createdAt"][:16]

        key = (
            order["customerId"],
            order["amount"],
            minute
        )

        if key in seen:
            duplicates.append(order)

        seen.add(key)
        groups[key].append(order)

    return duplicates, groups


def main():
    orders = load_orders()

    duplicates, groups = detect_duplicates(orders)

    duplicate_groups = {
        key: group
        for key, group in groups.items()
        if len(group) > 1
    }

    print("=" * 65)
    print("                RETAIL ORDER DESK")
    print("                TASK 3: DUPLICATE DETECTION")
    print("=" * 65)

    print(f"Total Orders              : {len(orders)}")
    print(f"Duplicate Orders Detected : {len(duplicates)}")
    print(f"Duplicate Groups          : {len(duplicate_groups)}")

    print("\n--- DUPLICATE ORDER DETAILS ---")

    if duplicate_groups:
        for key, group in list(duplicate_groups.items())[:10]:
            print("\nCustomer ID :", key[0])
            print("Amount      :", key[1])
            print("Date & Time :", key[2])

            for order in group:
                print("Order ID    :", order["orderId"])
    else:
        print("No duplicate orders found.")

    print("\n--- DATA STRUCTURES USED ---")
    print("Set        : Tracks previously encountered combinations")
    print("Dictionary : Groups orders with matching combinations")

    print("\n--- TIME COMPLEXITY ---")
    print("Average Time Complexity : O(n)")
    print("Space Complexity        : O(n)")

    print("=" * 65)


if __name__ == "__main__":
    main()
