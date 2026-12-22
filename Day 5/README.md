# Day 5 – Databases, Normalisation & Data Definition (SQL Server 2025 & MongoDB 8.0)

**Topics Covered:** Introduction to Databases · Normalisation · Managing Databases · Managing Tables and Collections · DML · Basic Retrieval · Primary Keys · Foreign Keys · Constraints · ER Diagrams · SQL Server Operations · MongoDB Operations

---

## Set 1 – Retail Inventory and Product Reviews

- Normalising the retail inventory spreadsheet to 3NF
- Identifying insertion, update and deletion anomalies
- Designing an ER diagram for inventory management
- Creating SQL Server database and tables with primary keys and foreign keys
- Implementing UNIQUE, CHECK, DEFAULT and referential action constraints
- Inserting at least 10 records per table
- Demonstrating four deliberately failing inserts: duplicate key, missing parent, negative quantity and NULL mandatory value
- Correcting supplier phone numbers using UPDATE and WHERE
- Removing discontinued SKUs using DELETE and WHERE
- Comparing SELECT results before and after modifications
- Identifying suitable MongoDB data: product reviews and search activity
- Creating a MongoDB reviews collection with $jsonSchema validation
- Performing insertMany, find, updateOne and deleteOne operations
- Comparing SQL Server and MongoDB operations

---

## Set 2 – Bank Branch Accounts and Customer Activity

- Normalising bank account data to 3NF/BCNF
- Identifying candidate keys and composite keys
- Designing an ER diagram for bank branch accounts
- Creating SQL Server tables using IDENTITY keys
- Implementing CHECK constraints for non-negative savings balances
- Enforcing UNIQUE constraints on account numbers
- Selecting and justifying cascading referential actions
- Differentiating DROP, TRUNCATE and DELETE operations
- Testing identity value behaviour and transaction rollback
- Inserting, updating and deleting sample bank records
- Retrieving account details using WHERE, AND, OR, IN and BETWEEN
- Filtering accounts opened in the last quarter with balances above a threshold
- Creating a capped collection in MongoDB for customer activity logs
- Inserting 20 customer activity documents
- Retrieving the last five login events of a particular customer
- Comparing MongoDB activity logs with relational SQL Server storage

---

## Set 3 – Hospital Patient Records and Clinical Notes

- Normalising hospital patient records to 3NF
- Separating Patient, Doctor, Department, Visit and Billing tables
- Explaining database decomposition steps
- Creating SQL Server database and tables with appropriate constraints
- Implementing valid visit dates and non-negative billing amounts
- Setting the default visit status to 'Open'
- Using ALTER TABLE to add an insurance_id column
- Renaming an existing table and dropping a constraint
- Documenting the effects of database schema modifications
- Performing INSERT, UPDATE and DELETE operations
- Retrieving patients visited in a specific month
- Finding doctors belonging to a particular department using WHERE and LIKE
- Modelling flexible clinical notes as MongoDB documents
- Creating a MongoDB collection with document validation
- Inserting clinical notes with two different document structures
- Querying clinical notes based on diagnosis
- Preparing an ER diagram and documenting three design assumptions

---