import subprocess
import sys

tasks = [
    ("TASK 1: SEARCHING", "Task1_Searching/searching.py"),
    ("TASK 2: SORTING", "Task2_Sorting/sorting.py"),
    ("TASK 3: DUPLICATE DETECTION", "Task3_Duplicates/duplicates.py"),
    ("TASK 4: STACK AND QUEUE", "Task4_Stack_Queue/stack_queue.py"),
    ("TASK 5: GREEDY AND DYNAMIC PROGRAMMING", "Task5_Greedy_DP/refund.py")
]

print("=" * 65)
print("                  RETAIL ORDER DESK")
print("              COMPLETE PROJECT EXECUTION")
print("=" * 65)

for title, script in tasks:
    print(f"\n\n{'#' * 65}")
    print(title)
    print("#" * 65)

    result = subprocess.run(
        [sys.executable, script],
        check=False
    )

    if result.returncode != 0:
        print(f"\nExecution failed: {script}")
        sys.exit(result.returncode)

print("\n\n" + "=" * 65)
print("       ALL FIVE TASKS EXECUTED SUCCESSFULLY")
print("=" * 65)
