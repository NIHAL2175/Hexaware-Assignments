
import csv
import time
import copy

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


def bubble_sort(orders):
    n = len(orders)

    for i in range(n):
        swapped = False

        for j in range(0, n - i - 1):
            if orders[j]["amount"] < orders[j + 1]["amount"]:
                orders[j], orders[j + 1] = orders[j + 1], orders[j]
                swapped = True

        if not swapped:
            break

    return orders


def merge_sort(orders):
    if len(orders) <= 1:
        return orders

    mid = len(orders) // 2

    left = merge_sort(orders[:mid])
    right = merge_sort(orders[mid:])

    return merge(left, right)


def merge(left, right):
    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):
        if left[i]["amount"] >= right[j]["amount"]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


def main():
    orders = load_orders()[:10000]

    bubble_data = copy.deepcopy(orders)
    merge_data = copy.deepcopy(orders)
    builtin_data = copy.deepcopy(orders)

    print("=" * 65)
    print("                RETAIL ORDER DESK")
    print("                TASK 2: SORTING")
    print("=" * 65)

    print(f"Total Orders: {len(orders)}")

    start = time.perf_counter()
    bubble_result = bubble_sort(bubble_data)
    bubble_time = time.perf_counter() - start

    start = time.perf_counter()
    merge_result = merge_sort(merge_data)
    merge_time = time.perf_counter() - start

    start = time.perf_counter()
    builtin_result = sorted(
        builtin_data,
        key=lambda order: order["amount"],
        reverse=True
    )
    builtin_time = time.perf_counter() - start

    print("\n--- EXECUTION TIME COMPARISON ---")
    print(f"Bubble Sort : {bubble_time:.6f} seconds")
    print(f"Merge Sort  : {merge_time:.6f} seconds")
    print(f"Built-in Sort: {builtin_time:.6f} seconds")

    print("\n--- TOP 10 ORDERS BY AMOUNT ---")
    print(f"{'Order ID':<15}{'Customer ID':<15}{'Amount':<15}")
    print("-" * 45)

    for order in merge_result[:10]:
        print(
            f"{order['orderId']:<15}"
            f"{order['customerId']:<15}"
            f"{order['amount']:<15}"
        )

    print("\n--- SORTING VALIDATION ---")

    print(
        "Bubble Sort Correct:",
        all(bubble_result[i]["amount"] >= bubble_result[i + 1]["amount"]
            for i in range(len(bubble_result) - 1))
    )

    print(
        "Merge Sort Correct:",
        all(merge_result[i]["amount"] >= merge_result[i + 1]["amount"]
            for i in range(len(merge_result) - 1))
    )

    print(
        "Built-in Sort Correct:",
        all(builtin_result[i]["amount"] >= builtin_result[i + 1]["amount"]
            for i in range(len(builtin_result) - 1))
    )

    print("\n--- TIME COMPLEXITY ---")
    print("Bubble Sort : O(n²)")
    print("Merge Sort  : O(n log n)")
    print("Built-in Sort: O(n log n)")

    print("=" * 65)


if __name__ == "__main__":
    main()
