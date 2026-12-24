# Day 8 – CTEs, Window Functions and Transactions (SQL Server 2025 & MongoDB 8.0)

**Topics Covered:** Correlated Subqueries · Common Table Expressions (CTEs) · Window Functions · Transactions and ACID · MongoDB Multi-document Transactions

---

## Set 1 – Bank Funds Transfer

- Solving five business tasks involving bank accounts, fund transfers and transaction processing
- Writing a funds-transfer script using BEGIN TRAN, COMMIT and ROLLBACK with TRY...CATCH and THROW
- Validating account balances and account status before processing debit transactions
- Demonstrating a deliberate failure after the debit operation and verifying that ROLLBACK restores the original account balances
- Using SAVEPOINT to roll back only the fee-posting operation while retaining the successful fund transfer
- Rewriting the monthly bank statement report using a Common Table Expression (CTE)
- Using ROW_NUMBER and LAG window functions to display transactions along with their previous balances
- Understanding READ COMMITTED and SNAPSHOT isolation levels through a two-session practical demonstration
- Implementing the equivalent bank funds-transfer operation using MongoDB sessions and multi-document transactions
- Understanding the cost and overhead of MongoDB multi-document transactions
- Documenting transaction behaviour, rollback evidence and isolation-level differences
- Deliverables: transfer.sql with rollback evidence, statement_cte.sql, transaction.js and a note on isolation levels

---

## Set 2 – Airline Seat Booking

- Solving five business tasks involving airline reservations, seat availability and booking transactions
- Writing an atomic booking transaction to check seat availability, insert booking records and update seat status with proper error handling
- Simulating two simultaneous booking requests for the same seat using two separate SQL Server sessions
- Comparing concurrent booking behaviour under READ COMMITTED and SERIALIZABLE isolation levels
- Understanding how transaction isolation prevents conflicting seat reservations
- Producing a ranked passenger fare report for each flight using RANK and DENSE_RANK window functions
- Understanding the differences between RANK and DENSE_RANK when multiple passengers have identical fares
- Rewriting the passenger ranking report using a Common Table Expression (CTE)
- Calculating the running total of revenue for each flight using SUM() OVER
- Implementing the equivalent airline booking operation in MongoDB using sessions and multi-document transactions
- Updating seat documents and inserting booking documents atomically using MongoDB transactions
- Documenting concurrent booking behaviour, ranking results and transaction outcomes
- Deliverables: booking_transaction.sql, ranking_report.sql, booking_txn.js and a short explanation of the observed behaviour

---

## Set 3 – Retail Inventory Reservation

- Solving five business tasks involving product inventory, order processing, stock reservation and sales analysis
- Writing a transaction to decrement product stock, insert order records and insert order-line records atomically
- Demonstrating transaction rollback when the available stock is insufficient to fulfil an order
- Using correlated subqueries to identify products whose stock is below the average stock level of their respective categories
- Building a CTE-based sales report to rank products within each category using ROW_NUMBER and PARTITION BY
- Identifying the top three best-selling products in each category
- Using LEAD and LAG window functions to calculate month-on-month sales changes for individual products
- Understanding the differences between MongoDB multi-document transactions and single-document atomic updates
- Identifying scenarios where MongoDB transactions are required for inventory reservation versus single-document atomic operations
- Demonstrating a single-document stock update using the MongoDB $inc operator
- Comparing SQL Server transactions and MongoDB atomic update operations for retail inventory management
- Documenting stock reservation, rollback behaviour, product rankings and month-on-month sales analysis
- Deliverables: reservation.sql, rank_report.sql, stock_update.js and an explanation note

---