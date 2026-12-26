USE Day9_TelecomDB;
GO

DECLARE @SubscriberID INT;
DECLARE low_balance_cursor CURSOR LOCAL FAST_FORWARD FOR
 SELECT SubscriberID FROM dbo.Subscribers
 WHERE SubscriberType='Prepaid' AND AccountStatus='Active' AND Balance<50;
OPEN low_balance_cursor;
FETCH NEXT FROM low_balance_cursor INTO @SubscriberID;
WHILE @@FETCH_STATUS=0
BEGIN
 INSERT dbo.Notifications(SubscriberID,MessageText)
 VALUES(@SubscriberID,'Your prepaid balance is below 50. Please recharge.');
 FETCH NEXT FROM low_balance_cursor INTO @SubscriberID;
END;
CLOSE low_balance_cursor;
DEALLOCATE low_balance_cursor;
GO

DECLARE @StartedAt DATETIME2=SYSDATETIME();
INSERT dbo.Notifications(SubscriberID,MessageText)
SELECT SubscriberID,'Your prepaid balance is below 50. Please recharge.'
FROM dbo.Subscribers
WHERE SubscriberType='Prepaid' AND AccountStatus='Active' AND Balance<50;
SELECT DATEDIFF(millisecond,@StartedAt,SYSDATETIME()) AS SetBasedElapsedMilliseconds;

SELECT SubscriberID,COUNT(*) AS NotificationCount
FROM dbo.Notifications
GROUP BY SubscriberID
ORDER BY SubscriberID;
