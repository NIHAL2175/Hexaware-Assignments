IF DB_ID(N'Day9_TelecomDB') IS NULL CREATE DATABASE Day9_TelecomDB;
GO
USE Day9_TelecomDB;
GO

IF OBJECT_ID('dbo.RechargeHistory','U') IS NULL
CREATE TABLE dbo.RechargeHistory(
 RechargeID INT IDENTITY(1,1) PRIMARY KEY,
 SubscriberID INT NOT NULL,
 RechargeAmount DECIMAL(10,2) NOT NULL,
 RechargeDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 PlanName NVARCHAR(50) NOT NULL,
 ValidityDays INT NOT NULL
);
IF OBJECT_ID('dbo.Notifications','U') IS NULL
CREATE TABLE dbo.Notifications(
 NotificationID INT IDENTITY(1,1) PRIMARY KEY,
 SubscriberID INT NOT NULL,
 MessageText NVARCHAR(250) NOT NULL,
 CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 IsRead BIT NOT NULL DEFAULT 0
);
IF OBJECT_ID('dbo.Subscribers','U') IS NULL
CREATE TABLE dbo.Subscribers(
 SubscriberID INT IDENTITY(1,1) PRIMARY KEY,
 SubscriberName NVARCHAR(100) NOT NULL,
 MobileNumber NVARCHAR(15) NOT NULL UNIQUE,
 SubscriberType NVARCHAR(15) NOT NULL,
 Balance DECIMAL(10,2) NOT NULL,
 PlanName NVARCHAR(50) NOT NULL,
 ValidUntil DATE NOT NULL,
 AccountStatus NVARCHAR(20) NOT NULL DEFAULT 'Active'
);
GO

IF NOT EXISTS(SELECT 1 FROM dbo.Subscribers)
BEGIN
 INSERT dbo.Subscribers(SubscriberName,MobileNumber,SubscriberType,Balance,PlanName,ValidUntil,AccountStatus) VALUES
 ('Kavin Raj','9000000101','Prepaid',35,'Basic','2027-01-15','Active'),
 ('Nila Kumar','9000000102','Prepaid',125,'Plus','2027-02-10','Active'),
 ('Arun Dev','9000000103','Postpaid',0,'Postpaid Max','2027-01-30','Active'),
 ('Priya Shah','9000000104','Prepaid',18,'Basic','2026-12-28','Active'),
 ('Sanjay Rao','9000000105','Prepaid',75,'Plus','2027-01-05','Active');
 INSERT dbo.RechargeHistory(SubscriberID,RechargeAmount,PlanName,ValidityDays) VALUES
 (1,49,'Basic',7),(1,99,'Basic',14),(2,199,'Plus',28),(4,49,'Basic',7),(5,99,'Plus',14);
 INSERT dbo.Notifications(SubscriberID,MessageText,IsRead) VALUES
 (1,'Your balance is low. Please recharge.',0),
 (4,'Your balance is low. Please recharge.',1);
END;
GO

CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT SubscriberID,SubscriberName,MobileNumber,Balance,PlanName,ValidUntil,AccountStatus
FROM dbo.Subscribers
WHERE SubscriberType='Prepaid';
GO

CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT s.SubscriberID,s.SubscriberName,COUNT(r.RechargeID) AS TotalRecharges,
       COALESCE(SUM(r.RechargeAmount),0) AS TotalAmount,
       MAX(r.RechargeDate) AS LastRechargeDate
FROM dbo.Subscribers s
LEFT JOIN dbo.RechargeHistory r ON r.SubscriberID=s.SubscriberID
WHERE s.SubscriberType='Prepaid'
GROUP BY s.SubscriberID,s.SubscriberName;
GO

SELECT * FROM dbo.vw_prepaid_subscribers ORDER BY SubscriberID;
SELECT * FROM dbo.vw_recharge_summary ORDER BY SubscriberID;
