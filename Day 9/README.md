# Day 9 – Views, Stored Procedures, Functions and Cursors (SQL Server 2025 & MongoDB 8.0)

**Topics Covered:** Views · Stored Procedures · Scalar and Table-Valued Functions · Cursors · Set-Based Operations · MongoDB Views

---

## Set 1 – Retail Order Fulfilment

- Solving five business tasks involving retail orders, order fulfilment, inventory management and customer follow-ups
- Creating `vw_order_summary` to display order information while hiding cost price and supplier details
- Creating `vw_low_stock` to identify products with low inventory levels
- Demonstrating updatable views using `WITH CHECK OPTION`
- Writing `usp_PlaceOrder` with input parameters and an OUTPUT parameter to return the generated order number
- Validating product stock availability, inserting orders and order lines, and updating inventory within a single transaction using `TRY...CATCH`
- Creating a scalar function `fn_OrderTotalWithTax` to calculate order totals including tax
- Implementing an inline table-valued function to retrieve orders belonging to a specific customer
- Understanding the differences between stored procedures and user-defined functions
- Writing a cursor-based procedure to identify orders pending for more than three days and insert follow-up records
- Rewriting the cursor-based implementation using a set-based approach
- Comparing cursor-based processing with set-based operations in terms of performance and efficiency
- Creating a MongoDB view using `db.createView()` to display order status counts
- Understanding the differences between SQL Server views and MongoDB views
- Documenting view security, order processing, function behaviour and cursor versus set-based execution
- Deliverables: `views.sql`, `procedures.sql`, `cursor.sql`, `mongo_view.js` and a comparison note (cursor versus set-based)

---

## Set 2 – Insurance Premium Processing

- Solving five business tasks involving insurance policies, premium calculations, policy renewals and audit logging
- Creating `vw_policy_due` to identify policies due for renewal within the next 30 days while displaying customer details and hiding sensitive columns
- Writing `usp_RenewPolicy` with validation for active policies and pending claims
- Implementing premium recalculation and audit record insertion within a transaction
- Creating a scalar function `fn_PremiumWithNoClaimDiscount` to calculate insurance premiums with a no-claim discount
- Implementing a table-valued function to return renewal quotes for a specific insurance agent
- Understanding the differences between scalar functions and table-valued functions
- Writing a cursor to identify policies with lapsed premiums and update their status to `Lapsed`
- Logging each policy status update during cursor-based processing
- Rewriting the cursor-based policy update using a set-based approach
- Comparing cursor-based and set-based processing for bulk policy updates
- Creating a MongoDB view to display customer communications filtered to unresolved complaints
- Documenting policy renewal validation, premium calculations, audit logging and cursor versus set-based execution
- Deliverables: `views.sql`, `procedures.sql`, `cursor.sql`, `mongo_view.js` and a comparison note

---

## Set 3 – Telecom Low-Balance Follow-up

- Solving five business tasks involving prepaid subscribers, recharge processing, account balances and customer notifications
- Creating `vw_prepaid_subscribers` to display prepaid subscriber information
- Creating `vw_recharge_summary` to summarize subscriber recharge activities
- Applying views to restrict the visibility of postpaid subscriber records
- Writing `usp_Recharge` with validation for recharge amount and plan details
- Implementing transactional balance updates and recharge-history insertion
- Returning the updated subscriber balance through an OUTPUT parameter
- Creating a scalar function `fn_ValidityDaysLeft` to calculate the remaining validity days of a subscriber
- Implementing a table-valued function to retrieve the last five recharge transactions for a subscriber
- Writing a cursor to identify subscribers with balances below 50 currency units and insert individual notification records
- Rewriting the notification process using a set-based `INSERT...SELECT` statement
- Comparing cursor-based and set-based notification processing using execution-time measurements
- Creating a MongoDB view on the notification-log collection to display the unread notification count for each subscriber
- Documenting subscriber balance validation, recharge transactions, notification processing and performance comparisons
- Deliverables: `views.sql`, `procedures.sql`, `cursor.sql`, `mongo_view.js` and a timing comparison

---