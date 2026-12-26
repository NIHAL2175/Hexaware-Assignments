IF DB_ID('Day9_RetailFulfilmentDB') IS NULL
    CREATE DATABASE Day9_RetailFulfilmentDB;
GO
USE Day9_RetailFulfilmentDB;
GO

IF OBJECT_ID('dbo.Customers', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers (
        CustomerID INT IDENTITY(1,1) PRIMARY KEY,
        CustomerName VARCHAR(100) NOT NULL,
        Email VARCHAR(150) NULL
    );
END;
GO

IF OBJECT_ID('dbo.Products', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products (
        ProductID INT IDENTITY(1,1) PRIMARY KEY,
        ProductName VARCHAR(100) NOT NULL,
        SellingPrice DECIMAL(10,2) NOT NULL,
        CostPrice DECIMAL(10,2) NOT NULL,
        SupplierName VARCHAR(100) NOT NULL,
        StockQty INT NOT NULL,
        CONSTRAINT CK_Products_StockQty CHECK (StockQty >= 0)
    );
END;
GO

IF OBJECT_ID('dbo.Orders', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        OrderID INT IDENTITY(1001,1) PRIMARY KEY,
        CustomerID INT NOT NULL REFERENCES dbo.Customers(CustomerID),
        OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        OrderStatus VARCHAR(20) NOT NULL DEFAULT 'Pending'
    );
END;
GO

IF OBJECT_ID('dbo.OrderLines', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderLines (
        OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
        ProductID INT NOT NULL REFERENCES dbo.Products(ProductID),
        Quantity INT NOT NULL CHECK (Quantity > 0),
        UnitPrice DECIMAL(10,2) NOT NULL
    );
END;
GO

IF OBJECT_ID('dbo.OrderFollowUps', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderFollowUps (
        FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
        FollowUpDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        FollowUpNote VARCHAR(200) NOT NULL
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BEGIN
    INSERT INTO dbo.Customers (CustomerName, Email)
    VALUES ('Anu', 'anu@example.com'), ('Kavin', 'kavin@example.com');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products (ProductName, SellingPrice, CostPrice, SupplierName, StockQty)
    VALUES ('Keyboard', 850.00, 500.00, 'TechSource', 20),
           ('Mouse', 450.00, 250.00, 'ClickDistributors', 5),
           ('Monitor', 7500.00, 6200.00, 'DisplayHub', 2);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Orders)
BEGIN
    INSERT INTO dbo.Orders (CustomerID, OrderDate, OrderStatus)
    VALUES (1, DATEADD(DAY, -5, SYSDATETIME()), 'Pending'),
           (2, DATEADD(DAY, -1, SYSDATETIME()), 'Shipped');

    INSERT INTO dbo.OrderLines (OrderID, ProductID, Quantity, UnitPrice)
    VALUES (1001, 1, 2, 850.00),
           (1001, 2, 1, 450.00),
           (1002, 3, 1, 7500.00);
END;
GO

CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    o.OrderStatus,
    SUM(ol.Quantity * ol.UnitPrice) AS OrderSubtotal
FROM dbo.Orders AS o
JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
GROUP BY o.OrderID, c.CustomerName, o.OrderDate, o.OrderStatus;
GO

CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT ProductID, ProductName, StockQty
FROM dbo.Products
WHERE StockQty < 10;
GO

CREATE OR ALTER VIEW dbo.vw_low_stock_edit
AS
SELECT ProductID, ProductName, SellingPrice, StockQty
FROM dbo.Products
WHERE StockQty < 10
WITH CHECK OPTION;
GO

SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;

UPDATE dbo.vw_low_stock_edit
SET StockQty = 8
WHERE ProductID = 2;

SELECT * FROM dbo.vw_low_stock_edit;
