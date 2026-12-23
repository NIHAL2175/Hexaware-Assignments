# Day 7 – Joins, Subqueries and Lookups (SQL Server 2025 & MongoDB 8.0)

**Topics Covered:** Equi and Self Joins · Subqueries (IN, EXISTS, ANY, ALL) · Nested Subqueries · Correlated and Uncorrelated Subqueries · MongoDB $lookup

---

## Set 1 – Logistics Shipment Analysis

- Solving ten business questions using INNER JOIN, LEFT JOIN, FULL OUTER JOIN and SELF JOIN
- Identifying shipments delayed by more than two days along with their carrier names
- Finding logistics hubs with no outbound shipments
- Identifying employees and their respective supervisors using self joins
- Finding customers who have shipped to every logistics hub using IN, EXISTS, ANY and ALL subqueries
- Identifying carriers whose average delivery delay is greater than the overall average delay
- Rewriting two subqueries using joins and comparing their readability and execution results
- Writing a nested subquery to find the second-highest shipping cost for each hub
- Understanding the differences between INNER, LEFT, FULL OUTER and SELF JOIN with practical examples
- Creating three MongoDB aggregation pipelines using $lookup to combine shipments with delivery events, customers with their shipments and carriers with delay statistics
- Understanding when embedding documents is better than using $lookup in MongoDB
- Comparing SQL Server joins and subqueries with MongoDB $lookup operations
- Documenting the purpose and expected result set of all ten SQL business questions
- Deliverables: advanced_reports.sql, reports.js and a note explaining the join type chosen for each question

---

## Set 2 – Bank Loan Portfolio

- Solving ten business questions involving loans, customers, branches, repayments and guarantors
- Identifying loans overdue by more than three instalments
- Finding customers who have loans across multiple bank branches
- Identifying guarantors who are also borrowers using self joins
- Finding bank branches that have no associated loans using LEFT JOIN
- Using correlated and uncorrelated subqueries to identify customers whose total loan exposure exceeds their branch average
- Using EXISTS and NOT EXISTS to find customers who have loans but have not made any repayments in the last 60 days
- Writing a nested subquery to identify branches whose highest loan amount is greater than the bank-wide average of branch maximum loan amounts
- Understanding the difference between correlated and uncorrelated subqueries with practical examples
- Creating three MongoDB aggregation pipelines using $lookup to combine loan documents with customer and repayment collections
- Retrieving the latest repayment record for each loan using MongoDB aggregation and $lookup
- Comparing SQL Server joins and subqueries with MongoDB lookup operations
- Documenting the purpose and expected result set of all ten SQL business questions
- Deliverables: advanced_reports.sql, reports.js and a join-selection note

---

## Set 3 – Retail Returns and Refunds

- Solving ten business questions involving product returns, refunds, customers, stores and employees
- Identifying products with a return rate greater than 10 percent
- Finding customers who have returned products but have not received any refunds
- Identifying stores with the highest total refund value
- Identifying employees and their respective managers using self joins
- Using IN and NOT IN subqueries to filter records based on return and refund conditions
- Understanding the NULL-related problem with NOT IN using a practical demonstration
- Correcting NOT IN NULL-related issues using NOT EXISTS
- Using ANY and ALL operators to compare each store's refund value with other stores in the same region
- Writing two nested subqueries and displaying their execution results
- Understanding the differences between IN, NOT IN, EXISTS, NOT EXISTS, ANY and ALL with practical examples
- Creating three MongoDB aggregation pipelines using $lookup with a returns-feedback collection
- Combining returns with customer feedback and analysing return-related information using MongoDB
- Comparing MongoDB $lookup pipelines with SQL Server joins and subqueries
- Documenting the purpose and expected result set of all ten SQL business questions
- Deliverables: advanced_reports.sql, reports.js and an explanation of the join and subquery choices

---