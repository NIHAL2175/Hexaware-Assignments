
import time
from collections import deque


class Stack:
    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if not self.is_empty():
            return self.items.pop()
        return None

    def is_empty(self):
        return len(self.items) == 0


class Queue:
    def __init__(self):
        self.items = deque()

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if not self.is_empty():
            return self.items.popleft()
        return None

    def is_empty(self):
        return len(self.items) == 0


def main():
    print("=" * 65)
    print("                RETAIL ORDER DESK")
    print("                TASK 4: STACK AND QUEUE")
    print("=" * 65)

    print("\n--- STACK: UNDO ORDER EDITS ---")

    stack = Stack()

    stack.push("Order 100101: Amount changed to 2500")
    stack.push("Order 100102: Address updated")
    stack.push("Order 100103: Quantity changed to 3")

    print("Current Stack:", stack.items)

    print("Undo Operation 1:", stack.pop())
    print("Undo Operation 2:", stack.pop())

    print("Remaining Stack:", stack.items)

    print("\n--- QUEUE: ORDER DISPATCH ---")

    queue = Queue()

    queue.enqueue("Order 100101")
    queue.enqueue("Order 100102")
    queue.enqueue("Order 100103")

    print("Dispatch Queue:", list(queue.items))

    print("Dispatched:", queue.dequeue())
    print("Dispatched:", queue.dequeue())

    print("Remaining Queue:", list(queue.items))

    print("\n--- PERFORMANCE COMPARISON ---")

    total_operations = 100000

    custom_stack = Stack()
    list_stack = []

    start = time.perf_counter()

    for i in range(total_operations):
        custom_stack.push(i)

    for i in range(total_operations):
        custom_stack.pop()

    custom_stack_time = time.perf_counter() - start

    start = time.perf_counter()

    for i in range(total_operations):
        list_stack.append(i)

    for i in range(total_operations):
        list_stack.pop()

    list_stack_time = time.perf_counter() - start

    custom_queue = Queue()
    list_queue = []
    deque_queue = deque()

    start = time.perf_counter()

    for i in range(total_operations):
        custom_queue.enqueue(i)

    for i in range(total_operations):
        custom_queue.dequeue()

    custom_queue_time = time.perf_counter() - start

    start = time.perf_counter()

    for i in range(total_operations):
        list_queue.append(i)

    for i in range(total_operations):
        list_queue.pop(0)

    list_queue_time = time.perf_counter() - start

    start = time.perf_counter()

    for i in range(total_operations):
        deque_queue.append(i)

    for i in range(total_operations):
        deque_queue.popleft()

    deque_queue_time = time.perf_counter() - start

    print(f"Custom Stack       : {custom_stack_time:.6f} seconds")
    print(f"Python List Stack  : {list_stack_time:.6f} seconds")
    print(f"Custom Queue       : {custom_queue_time:.6f} seconds")
    print(f"Python List Queue  : {list_queue_time:.6f} seconds")
    print(f"Deque Queue        : {deque_queue_time:.6f} seconds")

    print("\n--- TIME COMPLEXITY ---")
    print("Stack Push         : O(1)")
    print("Stack Pop          : O(1)")
    print("Queue Enqueue      : O(1)")
    print("Queue Dequeue      : O(1) using deque")
    print("List Queue Pop(0)  : O(n)")

    print("=" * 65)


if __name__ == "__main__":
    main()
