USE Day9_RetailFulfilmentDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_CreateOldOrderFollowUps_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID INT;

    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID
        FROM dbo.Orders
        WHERE OrderStatus = 'Pending'
          AND OrderDate < DATEADD(DAY, -3, SYSDATETIME());

    OPEN order_cursor;
    FETCH NEXT FROM order_cursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO dbo.OrderFollowUps (OrderID, FollowUpNote)
        VALUES (@OrderID, 'Follow up: order has been pending for more than 3 days.');

        FETCH NEXT FROM order_cursor INTO @OrderID;
    END;

    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
GO

EXEC dbo.usp_CreateOldOrderFollowUps_Cursor;
SELECT * FROM dbo.OrderFollowUps;
GO

DELETE FROM dbo.OrderFollowUps;
GO

INSERT INTO dbo.OrderFollowUps (OrderID, FollowUpNote)
SELECT
    OrderID,
    'Follow up: order has been pending for more than 3 days.'
FROM dbo.Orders
WHERE OrderStatus = 'Pending'
  AND OrderDate < DATEADD(DAY, -3, SYSDATETIME());
GO

SELECT * FROM dbo.OrderFollowUps;
GO
