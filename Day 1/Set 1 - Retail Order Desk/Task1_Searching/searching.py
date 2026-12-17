
import csv
import time

DATA_FILE = "Data/orders.csv"


def load_orders():
    orders = []

    with open(DATA_FILE, "r", newline="", encoding="utf-8") as file:
        reader = csv.DictReader(file)

        for row in reader:
            row["orderId"] = int(row["orderId"])
            row["amount"] = int(row["amount"])
            orders.append(row)

    return orders


def linear_search(orders, target_id):
    for order in orders:
        if order["orderId"] == target_id:
            return order
    return None


def binary_search(orders, target_id):
    low = 0
    high = len(orders) - 1

    while low <= high:
        mid = (low + high) // 2

        if orders[mid]["orderId"] == target_id:
            return orders[mid]
        elif orders[mid]["orderId"] < target_id:
            low = mid + 1
        else:
            high = mid - 1

    return None


def main():
    orders = load_orders()
    target_id = 125000

    print("=" * 55)
    print("          RETAIL ORDER DESK")
    print("          TASK 1: SEARCHING")
    print("=" * 55)

    print(f"Total Orders       : {len(orders)}")
    print(f"Searching Order ID : {target_id}")

    start = time.perf_counter()
    linear_result = linear_search(orders, target_id)
    linear_time = time.perf_counter() - start

    start = time.perf_counter()
    binary_result = binary_search(orders, target_id)
    binary_time = time.perf_counter() - start

    print("\n--- LINEAR SEARCH ---")
    print("Order Found        :", "Yes" if linear_result else "No")
    print("Order Details      :", linear_result)
    print(f"Execution Time     : {linear_time:.8f} seconds")

    print("\n--- BINARY SEARCH ---")
    print("Order Found        :", "Yes" if binary_result else "No")
    print("Order Details      :", binary_result)
    print(f"Execution Time     : {binary_time:.8f} seconds")

    print("\n--- PERFORMANCE COMPARISON ---")
    print("Both algorithms returned the same result:", linear_result == binary_result)

    print("\nTime Complexity:")
    print("Linear Search      : O(n)")
    print("Binary Search      : O(log n)")

    print("=" * 55)


if __name__ == "__main__":
    main()
