INSERT INTO dbo.Branches (BranchCode, BranchName, City) VALUES
('BR001','Anna Nagar Branch','Chennai'),
('BR002','T Nagar Branch','Chennai'),
('BR003','Adyar Branch','Chennai'),
('BR004','Velachery Branch','Chennai'),
('BR005','Tambaram Branch','Chennai'),
('BR006','Coimbatore Main','Coimbatore'),
('BR007','Madurai Main','Madurai'),
('BR008','Trichy Main','Trichy'),
('BR009','Salem Main','Salem'),
('BR010','Erode Main','Erode');

INSERT INTO dbo.Customers (CustomerCode, FullName, Email, Phone) VALUES
('C001','Arun Kumar','arun@example.com','9000000001'),
('C002','Priya Ravi','priya@example.com','9000000002'),
('C003','Karthik S','karthik@example.com','9000000003'),
('C004','Meena R','meena@example.com','9000000004'),
('C005','Vijay Anand','vijay@example.com','9000000005'),
('C006','Divya M','divya@example.com','9000000006'),
('C007','Rahul P','rahul@example.com','9000000007'),
('C008','Nisha K','nisha@example.com','9000000008'),
('C009','Sanjay V','sanjay@example.com','9000000009'),
('C010','Anitha S','anitha@example.com','9000000010');

INSERT INTO dbo.Accounts (AccountNumber, BranchID, AccountType, Balance, OpenDate, Status) VALUES
('AC100001',1,'Savings',25000.00,DATEADD(DAY,-20,CAST(GETDATE() AS DATE)),'Active'),
('AC100002',2,'Current',75000.00,DATEADD(DAY,-35,CAST(GETDATE() AS DATE)),'Active'),
('AC100003',3,'Savings',12000.00,DATEADD(DAY,-50,CAST(GETDATE() AS DATE)),'Active'),
('AC100004',4,'Salary',18000.00,DATEADD(DAY,-65,CAST(GETDATE() AS DATE)),'Active'),
('AC100005',5,'Savings',5000.00,DATEADD(DAY,-80,CAST(GETDATE() AS DATE)),'Inactive'),
('AC100006',6,'Current',95000.00,DATEADD(DAY,-100,CAST(GETDATE() AS DATE)),'Active'),
('AC100007',7,'Savings',32000.00,DATEADD(DAY,-120,CAST(GETDATE() AS DATE)),'Active'),
('AC100008',8,'Salary',22000.00,DATEADD(DAY,-140,CAST(GETDATE() AS DATE)),'Active'),
('AC100009',9,'Savings',8000.00,DATEADD(DAY,-160,CAST(GETDATE() AS DATE)),'Active'),
('AC100010',10,'Current',110000.00,DATEADD(DAY,-180,CAST(GETDATE() AS DATE)),'Active');

INSERT INTO dbo.AccountCustomer (AccountID, CustomerID, HolderRole) VALUES
(1,1,'Primary'),(2,2,'Primary'),(3,3,'Primary'),(4,4,'Primary'),(5,5,'Primary'),
(6,6,'Primary'),(7,7,'Primary'),(8,8,'Primary'),(9,9,'Primary'),(10,10,'Primary'),
(1,2,'Joint');

INSERT INTO dbo.CustomerActivity (CustomerID, ActivityType, ActivityDate, ActivityDetails) VALUES
(1,'Login',DATEADD(DAY,-1,SYSDATETIME()),'Mobile banking login'),
(2,'Transfer',DATEADD(DAY,-2,SYSDATETIME()),'Fund transfer completed'),
(3,'Login',DATEADD(DAY,-3,SYSDATETIME()),'Web banking login'),
(4,'Balance Check',DATEADD(DAY,-4,SYSDATETIME()),'Balance viewed'),
(5,'Login',DATEADD(DAY,-5,SYSDATETIME()),'Mobile banking login'),
(6,'Payment',DATEADD(DAY,-6,SYSDATETIME()),'Utility payment'),
(7,'Login',DATEADD(DAY,-7,SYSDATETIME()),'Web banking login'),
(8,'Profile Update',DATEADD(DAY,-8,SYSDATETIME()),'Email updated'),
(9,'Login',DATEADD(DAY,-9,SYSDATETIME()),'Mobile banking login'),
(10,'Transfer',DATEADD(DAY,-10,SYSDATETIME()),'Fund transfer completed');
GO


SELECT 'Branches' AS TableName, COUNT(*) AS TotalRows FROM dbo.Branches
UNION ALL SELECT 'Customers', COUNT(*) FROM dbo.Customers
UNION ALL SELECT 'Accounts', COUNT(*) FROM dbo.Accounts
UNION ALL SELECT 'AccountCustomer', COUNT(*) FROM dbo.AccountCustomer
UNION ALL SELECT 'CustomerActivity', COUNT(*) FROM dbo.CustomerActivity;
GO


SELECT a.AccountNumber, a.AccountType, a.Balance, a.OpenDate, b.BranchName
FROM dbo.Accounts a
JOIN dbo.Branches b ON a.BranchID = b.BranchID
WHERE a.OpenDate BETWEEN DATEADD(QUARTER, -1, CAST(GETDATE() AS DATE)) AND CAST(GETDATE() AS DATE)
  AND a.Balance >= 10000
  AND (a.AccountType IN ('Savings', 'Current') OR a.Status = 'Active');
GO
