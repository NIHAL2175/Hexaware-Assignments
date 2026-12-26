USE Day9_RetailFulfilmentDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @OrderNumber = NULL;

    BEGIN TRY
        IF @Quantity <= 0
            THROW 50001, 'Quantity must be greater than zero.', 1;

        BEGIN TRANSACTION;

        DECLARE @AvailableStock INT, @Price DECIMAL(10,2);

        SELECT @AvailableStock = StockQty, @Price = SellingPrice
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @ProductID;

        IF @AvailableStock IS NULL
            THROW 50002, 'Product was not found.', 1;

        IF @AvailableStock < @Quantity
            THROW 50003, 'Insufficient stock.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = @CustomerID)
            THROW 50004, 'Customer was not found.', 1;

        INSERT INTO dbo.Orders (CustomerID, OrderDate, OrderStatus)
        VALUES (@CustomerID, SYSDATETIME(), 'Pending');

        SET @OrderNumber = CONVERT(INT, SCOPE_IDENTITY());

        INSERT INTO dbo.OrderLines (OrderID, ProductID, Quantity, UnitPrice)
        VALUES (@OrderNumber, @ProductID, @Quantity, @Price);

        UPDATE dbo.Products
        SET StockQty = StockQty - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;

        SELECT @OrderNumber AS OrderNumber, 'Order placed successfully' AS Result;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        SET @OrderNumber = NULL;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID INT,
    @TaxRate DECIMAL(5,4)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    SELECT @Total = SUM(Quantity * UnitPrice) * (1 + @TaxRate)
    FROM dbo.OrderLines
    WHERE OrderID = @OrderID;

    RETURN ISNULL(@Total, 0);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        o.OrderDate,
        o.OrderStatus,
        SUM(ol.Quantity * ol.UnitPrice) AS OrderSubtotal
    FROM dbo.Orders AS o
    JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
    WHERE o.CustomerID = @CustomerID
    GROUP BY o.OrderID, o.OrderDate, o.OrderStatus
);
GO

DECLARE @NewOrderNumber INT;
EXEC dbo.usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 1,
    @Quantity = 1,
    @OrderNumber = @NewOrderNumber OUTPUT;
SELECT @NewOrderNumber AS CapturedOrderNumber;
GO

SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID, 0.0500) AS TotalWithTax
FROM dbo.Orders;
GO

SELECT * FROM dbo.fn_CustomerOrders(1);
GO
