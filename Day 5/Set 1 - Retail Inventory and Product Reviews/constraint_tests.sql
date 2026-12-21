USE RetailInventoryDB;
GO

INSERT INTO dbo.Categories (CategoryID, CategoryName)
VALUES (1, N'Duplicate Category');
GO

INSERT INTO dbo.Products
(ProductID, SKU, ProductName, CategoryID, SupplierID)
VALUES (999, 'SKU-999', N'Invalid Parent Product', 999, 1);
GO

INSERT INTO dbo.Inventory
(ProductID, WarehouseID, Quantity, ReorderLevel)
VALUES (101, 10, -5, 2);
GO

INSERT INTO dbo.Products
(ProductID, SKU, ProductName, CategoryID, SupplierID)
VALUES (998, 'SKU-998', NULL, 1, 1);
GO