# Day 6 – Functions, Aggregation, Grouping & Joins (SQL Server 2025 & MongoDB 8.0)

**Topics Covered:** Data Integrity and Functions · Aggregate Functions · GROUP BY and HAVING · Joins · String, Date and Mathematical Functions · MongoDB Aggregation Basics

---

## Set 1 – Retail Sales Reporting

- Generating top-5 products based on total sales revenue
- Calculating month-wise sales using aggregate and date functions
- Identifying customers who placed more than three orders using GROUP BY and HAVING
- Calculating average basket value for each city
- Finding orders without payment using LEFT JOIN
- Identifying customers who have not placed any orders
- Calculating product-category revenue and percentage contribution
- Identifying the day with the highest total sales
- Applying UPPER, CONCAT, DATEDIFF, FORMAT and ROUND functions to generate customer-friendly report columns
- Understanding NULL behaviour in COUNT(*), COUNT(column) and AVG with practical examples
- Comparing WHERE and HAVING with suitable queries
- Documenting the purpose and expected result set of all eight SQL queries
- Creating three MongoDB aggregation pipelines using $match, $group and $sort
- Generating month-wise sales, top-selling products and average basket value reports using MongoDB
- Comparing SQL Server reporting queries with MongoDB aggregation pipelines

---

## Set 2 – Insurance Policy Reporting

- Generating a list of insurance policies expiring within the next 30 days
- Calculating total premium collected for each insurance product
- Identifying customers holding more than one active insurance policy
- Calculating claim ratios for each insurance product
- Finding insurance policies without any associated claims using LEFT JOIN
- Calculating average premiums based on customer age bands
- Generating monthly reports of newly registered insurance policies
- Identifying the top-5 insurance agents based on premium collection
- Applying DATEADD, DATEDIFF, CASE and string functions to calculate policy age bands and mask policy numbers
- Understanding the difference between WHERE and HAVING using insurance reporting queries
- Documenting the purpose and expected output of all eight SQL queries
- Creating three MongoDB aggregation pipelines using a claims-notes collection
- Calculating the number of claims grouped by claim status
- Calculating average claim settlement time
- Identifying the top-three damage categories based on claim frequency
- Comparing relational insurance reporting with MongoDB aggregation operations

---

## Set 3 – Telecom Usage and Billing Reporting

- Calculating total call minutes for each telecom plan
- Identifying subscribers who have exceeded their allocated data limits
- Generating month-wise revenue reports using invoices and payment records
- Finding invoices overdue by more than 15 days
- Identifying subscribers without any recorded usage using LEFT JOIN
- Calculating Average Revenue Per User (ARPU) for each telecom circle
- Analysing telecom plan popularity based on subscriber count
- Identifying the top-10 subscribers based on data consumption
- Applying string and date functions to format invoice numbers and calculate payment due-date status
- Demonstrating the effect of NULL values on SUM and AVG using subscribers with missing usage records
- Documenting the purpose and expected output of all eight SQL queries
- Creating three MongoDB aggregation pipelines using a usage-events collection
- Calculating hourly usage statistics using $group and date aggregation operators
- Calculating average session length across usage events
- Identifying the busiest cell tower based on usage activity
- Comparing MongoDB usage-event aggregation with SQL Server telecom reporting

---