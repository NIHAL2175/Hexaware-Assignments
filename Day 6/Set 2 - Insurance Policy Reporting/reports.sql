IF DB_ID('InsuranceDB') IS NULL CREATE DATABASE InsuranceDB;
GO
USE InsuranceDB;
GO
IF OBJECT_ID('dbo.Claims','U') IS NOT NULL DROP TABLE dbo.Claims;
IF OBJECT_ID('dbo.Premiums','U') IS NOT NULL DROP TABLE dbo.Premiums;
IF OBJECT_ID('dbo.Policies','U') IS NOT NULL DROP TABLE dbo.Policies;
IF OBJECT_ID('dbo.InsuranceCustomers','U') IS NOT NULL DROP TABLE dbo.InsuranceCustomers;
GO
CREATE TABLE InsuranceCustomers(CustomerID INT PRIMARY KEY,CustomerName VARCHAR(80),DateOfBirth DATE);
CREATE TABLE Policies(PolicyID INT PRIMARY KEY,PolicyNumber VARCHAR(30),CustomerID INT,Product VARCHAR(40),AgentName VARCHAR(80),StartDate DATE,ExpiryDate DATE,Status VARCHAR(20),FOREIGN KEY(CustomerID) REFERENCES InsuranceCustomers(CustomerID));
CREATE TABLE Premiums(PremiumID INT PRIMARY KEY,PolicyID INT,Amount DECIMAL(10,2),PaidDate DATE,FOREIGN KEY(PolicyID) REFERENCES Policies(PolicyID));
CREATE TABLE Claims(ClaimID INT PRIMARY KEY,PolicyID INT,ClaimStatus VARCHAR(20),ClaimAmount DECIMAL(10,2),SettlementDays INT,DamageCategory VARCHAR(40),ClaimDate DATE,FOREIGN KEY(PolicyID) REFERENCES Policies(PolicyID));
GO
INSERT InsuranceCustomers VALUES(1,'Anita Rao','1988-04-10'),(2,'Bala Kumar','1972-08-21'),(3,'Charu Das','1998-01-15'),(4,'Deepak Shah','1965-11-03'),(5,'Esha Paul','2002-05-17');
INSERT Policies VALUES
(201,'POL-9001201',1,'Health','Agent A','2025-01-01',DATEADD(DAY,15,CAST(GETDATE() AS DATE)),'Active'),
(202,'POL-9001202',1,'Motor','Agent B','2024-05-01',DATEADD(DAY,90,CAST(GETDATE() AS DATE)),'Active'),
(203,'POL-9001203',2,'Health','Agent A','2023-02-01',DATEADD(DAY,10,CAST(GETDATE() AS DATE)),'Active'),
(204,'POL-9001204',3,'Travel','Agent C','2026-01-01',DATEADD(DAY,200,CAST(GETDATE() AS DATE)),'Active'),
(205,'POL-9001205',4,'Motor','Agent B','2022-06-01',DATEADD(DAY,-20,CAST(GETDATE() AS DATE)),'Expired'),
(206,'POL-9001206',5,'Health','Agent D','2026-03-01',DATEADD(DAY,300,CAST(GETDATE() AS DATE)),'Active');
INSERT Premiums VALUES(1,201,12000,'2026-01-10'),(2,202,8000,'2026-02-10'),(3,203,15000,'2026-03-10'),(4,204,3000,'2026-04-10'),(5,205,7000,'2026-05-10'),(6,206,10000,'2026-06-10'),(7,201,12000,'2026-07-10');
INSERT Claims VALUES(1,202,'Settled',20000,12,'Accident','2026-02-15'),(2,205,'Approved',5000,20,'Collision','2026-05-20'),(3,204,'Pending',1500,NULL,'Baggage','2026-06-10'),(4,201,'Settled',4000,8,'Medical','2026-07-15');
GO

SELECT PolicyID,PolicyNumber,ExpiryDate FROM Policies
WHERE ExpiryDate>=CAST(GETDATE() AS DATE) AND ExpiryDate<DATEADD(DAY,30,CAST(GETDATE() AS DATE));

SELECT p.Product,SUM(pr.Amount) AS PremiumCollected FROM Policies p JOIN Premiums pr ON p.PolicyID=pr.PolicyID GROUP BY p.Product;

SELECT c.CustomerID,c.CustomerName,COUNT(*) AS ActivePolicies FROM InsuranceCustomers c JOIN Policies p ON c.CustomerID=p.CustomerID
WHERE p.Status='Active' GROUP BY c.CustomerID,c.CustomerName HAVING COUNT(*)>1;

SELECT p.Product,ROUND(SUM(ISNULL(c.ClaimAmount,0))/NULLIF(SUM(DISTINCT pr.Amount),0),2) AS ClaimToPremiumRatio
FROM Policies p LEFT JOIN Claims c ON p.PolicyID=c.PolicyID LEFT JOIN Premiums pr ON p.PolicyID=pr.PolicyID
GROUP BY p.Product;

SELECT p.PolicyID,p.PolicyNumber FROM Policies p LEFT JOIN Claims c ON p.PolicyID=c.PolicyID WHERE c.ClaimID IS NULL;

SELECT CASE WHEN DATEDIFF(YEAR,c.DateOfBirth,GETDATE())<30 THEN 'Under 30'
 WHEN DATEDIFF(YEAR,c.DateOfBirth,GETDATE())<50 THEN '30-49' ELSE '50+' END AS AgeBand,
 ROUND(AVG(pr.Amount),2) AS AveragePremium
FROM InsuranceCustomers c JOIN Policies p ON c.CustomerID=p.CustomerID JOIN Premiums pr ON p.PolicyID=pr.PolicyID
GROUP BY CASE WHEN DATEDIFF(YEAR,c.DateOfBirth,GETDATE())<30 THEN 'Under 30'
 WHEN DATEDIFF(YEAR,c.DateOfBirth,GETDATE())<50 THEN '30-49' ELSE '50+' END;

SELECT FORMAT(StartDate,'yyyy-MM') AS PolicyMonth,COUNT(*) AS NewPolicies FROM Policies GROUP BY FORMAT(StartDate,'yyyy-MM') ORDER BY PolicyMonth;

SELECT TOP 5 p.AgentName,SUM(pr.Amount) AS TotalPremium FROM Policies p JOIN Premiums pr ON p.PolicyID=pr.PolicyID
GROUP BY p.AgentName ORDER BY TotalPremium DESC;

SELECT PolicyID,CONCAT(LEFT(PolicyNumber,4),'-****-',RIGHT(PolicyNumber,3)) AS MaskedPolicyNumber,
 DATEDIFF(MONTH,StartDate,GETDATE()) AS PolicyAgeMonths,
 CASE WHEN ExpiryDate<CAST(GETDATE() AS DATE) THEN 'Expired'
 WHEN DATEDIFF(DAY,GETDATE(),ExpiryDate)<=30 THEN 'Expiring Soon' ELSE 'Active' END AS DueStatus
FROM Policies;

SELECT CustomerID,COUNT(*) AS ActivePolicyCount FROM Policies WHERE Status='Active'
GROUP BY CustomerID HAVING COUNT(*)>1;
