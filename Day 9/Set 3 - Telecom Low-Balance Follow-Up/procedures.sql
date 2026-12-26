USE Day9_TelecomDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft(@ValidUntil DATE)
RETURNS INT
AS
BEGIN
 RETURN CASE WHEN @ValidUntil<CONVERT(date,GETDATE()) THEN 0
             ELSE DATEDIFF(day,CONVERT(date,GETDATE()),@ValidUntil) END;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges(@SubscriberID INT)
RETURNS TABLE
AS
RETURN
(
 SELECT TOP (5) RechargeID,SubscriberID,RechargeAmount,RechargeDate,PlanName,ValidityDays
 FROM dbo.RechargeHistory
 WHERE SubscriberID=@SubscriberID
 ORDER BY RechargeDate DESC,RechargeID DESC
);
GO

CREATE OR ALTER PROCEDURE dbo.usp_Recharge
 @SubscriberID INT,
 @Amount DECIMAL(10,2),
 @PlanName NVARCHAR(50),
 @ValidityDays INT,
 @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 SET @NewBalance=NULL;
 BEGIN TRY
  BEGIN TRANSACTION;
  IF @Amount<=0 OR @ValidityDays<=0
     THROW 51001,'Recharge amount and validity must be positive.',1;
  IF @PlanName NOT IN ('Basic','Plus')
     THROW 51002,'Invalid recharge plan. Use Basic or Plus.',1;
  IF NOT EXISTS(SELECT 1 FROM dbo.Subscribers WITH (UPDLOCK,HOLDLOCK)
                WHERE SubscriberID=@SubscriberID AND SubscriberType='Prepaid'
                  AND AccountStatus='Active')
     THROW 51003,'Active prepaid subscriber not found.',1;

  UPDATE dbo.Subscribers
   SET Balance=Balance+@Amount,PlanName=@PlanName,
       ValidUntil=DATEADD(day,@ValidityDays,CONVERT(date,GETDATE()))
   WHERE SubscriberID=@SubscriberID;
  SELECT @NewBalance=Balance FROM dbo.Subscribers WHERE SubscriberID=@SubscriberID;
  INSERT dbo.RechargeHistory(SubscriberID,RechargeAmount,PlanName,ValidityDays)
   VALUES(@SubscriberID,@Amount,@PlanName,@ValidityDays);
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
GO

DECLARE @Balance DECIMAL(10,2);
EXEC dbo.usp_Recharge @SubscriberID=1,@Amount=99,@PlanName='Basic',
 @ValidityDays=14,@NewBalance=@Balance OUTPUT;
SELECT @Balance AS NewBalance;

SELECT SubscriberID,SubscriberName,dbo.fn_ValidityDaysLeft(ValidUntil) AS ValidityDaysLeft
FROM dbo.Subscribers WHERE SubscriberType='Prepaid';
SELECT * FROM dbo.fn_LastFiveRecharges(1);
