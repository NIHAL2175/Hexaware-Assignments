IF OBJECT_ID('dbo.CustomerActivity', 'U') IS NOT NULL DROP TABLE dbo.CustomerActivity;
IF OBJECT_ID('dbo.AccountCustomer', 'U') IS NOT NULL DROP TABLE dbo.AccountCustomer;
IF OBJECT_ID('dbo.Accounts', 'U') IS NOT NULL DROP TABLE dbo.Accounts;
IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL DROP TABLE dbo.Customers;
IF OBJECT_ID('dbo.Branches', 'U') IS NOT NULL DROP TABLE dbo.Branches;
GO

CREATE TABLE dbo.Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchCode NVARCHAR(10) NOT NULL UNIQUE,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(80) NOT NULL
);

CREATE TABLE dbo.Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerCode NVARCHAR(15) NOT NULL UNIQUE,
    FullName NVARCHAR(120) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Phone NVARCHAR(20) NULL
);

CREATE TABLE dbo.Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNumber NVARCHAR(20) NOT NULL UNIQUE,
    BranchID INT NOT NULL,
    AccountType NVARCHAR(20) NOT NULL CHECK (AccountType IN ('Savings', 'Current', 'Salary')),
    Balance DECIMAL(12,2) NOT NULL,
    OpenDate DATE NOT NULL,
    Status NVARCHAR(15) NOT NULL CONSTRAINT DF_Accounts_Status DEFAULT ('Active'),
    CONSTRAINT CK_Accounts_SavingsBalance CHECK (AccountType <> 'Savings' OR Balance >= 0),
    CONSTRAINT FK_Accounts_Branches FOREIGN KEY (BranchID)
        REFERENCES dbo.Branches(BranchID) ON DELETE NO ACTION
);


CREATE TABLE dbo.AccountCustomer (
    AccountID INT NOT NULL,
    CustomerID INT NOT NULL,
    HolderRole NVARCHAR(20) NOT NULL CONSTRAINT DF_AccountCustomer_Role DEFAULT ('Primary'),
    CONSTRAINT PK_AccountCustomer PRIMARY KEY (AccountID, CustomerID),
    CONSTRAINT FK_AccountCustomer_Accounts FOREIGN KEY (AccountID)
        REFERENCES dbo.Accounts(AccountID) ON DELETE CASCADE,
    CONSTRAINT FK_AccountCustomer_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID) ON DELETE NO ACTION
);

CREATE TABLE dbo.CustomerActivity (
    ActivityID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    ActivityType NVARCHAR(40) NOT NULL,
    ActivityDate DATETIME2 NOT NULL CONSTRAINT DF_CustomerActivity_Date DEFAULT (SYSDATETIME()),
    ActivityDetails NVARCHAR(250) NULL,
    CONSTRAINT FK_CustomerActivity_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID) ON DELETE CASCADE
);
GO

IF OBJECT_ID('dbo.OperationDemo', 'U') IS NOT NULL DROP TABLE dbo.OperationDemo;
CREATE TABLE dbo.OperationDemo (
    DemoID INT IDENTITY(1,1) PRIMARY KEY,
    DemoName NVARCHAR(50) NOT NULL
);
INSERT INTO dbo.OperationDemo (DemoName) VALUES ('First'), ('Second'), ('Third');
GO


DELETE FROM dbo.OperationDemo WHERE DemoID = 2;
SELECT * FROM dbo.OperationDemo;


TRUNCATE TABLE dbo.OperationDemo;
INSERT INTO dbo.OperationDemo (DemoName) VALUES ('After truncate');
SELECT * FROM dbo.OperationDemo;


DROP TABLE dbo.OperationDemo;
GO

