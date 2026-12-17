
def greedy_refund(coins, amount):
    coins = sorted(coins, reverse=True)
    result = []

    for coin in coins:
        while amount >= coin:
            amount -= coin
            result.append(coin)

    if amount != 0:
        return None

    return result


def dp_refund(coins, amount):
    dp = [float("inf")] * (amount + 1)
    previous_coin = [0] * (amount + 1)

    dp[0] = 0

    for current_amount in range(1, amount + 1):
        for coin in coins:
            if current_amount >= coin:
                if dp[current_amount - coin] + 1 < dp[current_amount]:
                    dp[current_amount] = dp[current_amount - coin] + 1
                    previous_coin[current_amount] = coin

    if dp[amount] == float("inf"):
        return None

    result = []
    current_amount = amount

    while current_amount > 0:
        coin = previous_coin[current_amount]
        result.append(coin)
        current_amount -= coin

    return result


def main():
    coins = [1, 3, 4]
    amount = 6

    greedy_result = greedy_refund(coins, amount)
    dp_result = dp_refund(coins, amount)

    print("=" * 65)
    print("                RETAIL ORDER DESK")
    print("                TASK 5: GREEDY AND DYNAMIC PROGRAMMING")
    print("=" * 65)

    print("Available Denominations :", coins)
    print("Refund Amount           :", amount)

    print("\n--- GREEDY ALGORITHM ---")
    print("Coins Used              :", greedy_result)
    print("Minimum Coins           :", len(greedy_result) if greedy_result else "Not Possible")

    print("\n--- DYNAMIC PROGRAMMING ---")
    print("Coins Used              :", dp_result)
    print("Minimum Coins           :", len(dp_result) if dp_result else "Not Possible")

    print("\n--- PERFORMANCE COMPARISON ---")

    print("Greedy Coin Count       :", len(greedy_result) if greedy_result else "Not Possible")
    print("DP Coin Count           :", len(dp_result) if dp_result else "Not Possible")

    if greedy_result and dp_result:
        print("Greedy Optimal          :", len(greedy_result) == len(dp_result))

    print("\n--- TIME COMPLEXITY ---")
    print("Greedy Algorithm        : O(n log n + amount)")
    print("Dynamic Programming     : O(amount × n)")

    print("=" * 65)


if __name__ == "__main__":
    main()
