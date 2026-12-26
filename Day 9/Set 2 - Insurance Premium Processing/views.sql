IF DB_ID(N'Day9_InsuranceDB') IS NULL CREATE DATABASE Day9_InsuranceDB;
GO
USE Day9_InsuranceDB;
GO

IF OBJECT_ID('dbo.PolicyAudit','U') IS NULL
CREATE TABLE dbo.PolicyAudit(
 AuditID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT NOT NULL,
 ActionName NVARCHAR(50) NOT NULL,
 Details NVARCHAR(300) NULL,
 ActionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
IF OBJECT_ID('dbo.Claims','U') IS NULL
CREATE TABLE dbo.Claims(
 ClaimID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT NOT NULL,
 ClaimStatus NVARCHAR(20) NOT NULL,
 ClaimAmount DECIMAL(12,2) NOT NULL
);
IF OBJECT_ID('dbo.Policies','U') IS NULL
CREATE TABLE dbo.Policies(
 PolicyID INT IDENTITY(1,1) PRIMARY KEY,
 CustomerID INT NOT NULL,
 PolicyNumber NVARCHAR(30) NOT NULL UNIQUE,
 PolicyType NVARCHAR(40) NOT NULL,
 StartDate DATE NOT NULL,
 EndDate DATE NOT NULL,
 Premium DECIMAL(12,2) NOT NULL,
 PolicyStatus NVARCHAR(20) NOT NULL
);
IF OBJECT_ID('dbo.Customers','U') IS NULL
CREATE TABLE dbo.Customers(
 CustomerID INT IDENTITY(1,1) PRIMARY KEY,
 CustomerName NVARCHAR(100) NOT NULL,
 Email NVARCHAR(120) NOT NULL,
 Phone NVARCHAR(20) NULL,
 DateOfBirth DATE NULL,
 NationalID NVARCHAR(30) NULL
);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BEGIN
 INSERT dbo.Customers(CustomerName,Email,Phone,DateOfBirth,NationalID) VALUES
 ('Ananya Rao','ananya@example.com','9000000001','1995-04-12','ID-1001'),
 ('Rahul Kumar','rahul@example.com','9000000002','1988-08-23','ID-1002'),
 ('Meera Iyer','meera@example.com','9000000003','1992-01-15','ID-1003'),
 ('Arjun Das','arjun@example.com','9000000004','1985-11-09','ID-1004');
 INSERT dbo.Policies(CustomerID,PolicyNumber,PolicyType,StartDate,EndDate,Premium,PolicyStatus) VALUES
 (1,'POL-1001','Health','2025-01-01','2027-01-20',12000,'Active'),
 (2,'POL-1002','Life','2025-02-01','2027-01-28',18000,'Active'),
 (3,'POL-1003','Vehicle','2025-03-01','2027-02-15',9000,'Active'),
 (4,'POL-1004','Health','2024-01-01','2026-11-30',15000,'Lapsed');
 INSERT dbo.Claims(PolicyID,ClaimStatus,ClaimAmount) VALUES
 (1,'Approved',2500),(2,'Pending',5000),(3,'Closed',1200);
END;
GO

CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT p.PolicyID,p.PolicyNumber,p.PolicyType,p.EndDate,p.Premium,p.PolicyStatus,
       c.CustomerID,c.CustomerName,c.Email,c.Phone
FROM dbo.Policies AS p
JOIN dbo.Customers AS c ON c.CustomerID=p.CustomerID
WHERE p.EndDate >= CONVERT(date,GETDATE())
  AND p.EndDate < DATEADD(day,31,CONVERT(date,GETDATE()));
GO

SELECT * FROM dbo.vw_policy_due ORDER BY EndDate;
