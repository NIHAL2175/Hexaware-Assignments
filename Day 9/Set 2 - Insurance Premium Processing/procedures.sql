USE Day9_InsuranceDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(@BasePremium DECIMAL(12,2), @HasNoClaim BIT)
RETURNS DECIMAL(12,2)
AS
BEGIN
 RETURN CASE WHEN @HasNoClaim=1 THEN @BasePremium*0.90 ELSE @BasePremium END;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_RenewalQuotes(@AgentCustomerID INT)
RETURNS TABLE
AS
RETURN
(
 SELECT p.PolicyID,p.PolicyNumber,p.CustomerID,p.PolicyType,p.EndDate,
        p.Premium AS CurrentPremium,
        dbo.fn_PremiumWithNoClaimDiscount(p.Premium,
          CASE WHEN EXISTS(SELECT 1 FROM dbo.Claims cl
                           WHERE cl.PolicyID=p.PolicyID AND cl.ClaimStatus='Pending')
               THEN 0 ELSE 1 END) AS QuotedPremium
 FROM dbo.Policies p
 WHERE p.CustomerID=@AgentCustomerID AND p.PolicyStatus='Active'
);
GO

CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
 @PolicyID INT,
 @NewEndDate DATE,
 @NewPremium DECIMAL(12,2),
 @Renewed BIT OUTPUT
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 SET @Renewed=0;
 BEGIN TRY
  BEGIN TRANSACTION;
  IF NOT EXISTS(SELECT 1 FROM dbo.Policies WITH (UPDLOCK,HOLDLOCK)
                WHERE PolicyID=@PolicyID AND PolicyStatus='Active')
     THROW 50001,'Policy does not exist or is not active.',1;
  IF EXISTS(SELECT 1 FROM dbo.Claims WHERE PolicyID=@PolicyID AND ClaimStatus='Pending')
     THROW 50002,'Renewal blocked: a claim is pending.',1;
  IF @NewEndDate<=CONVERT(date,GETDATE()) OR @NewPremium<=0
     THROW 50003,'Provide a future end date and a positive premium.',1;

  UPDATE dbo.Policies
    SET EndDate=@NewEndDate,Premium=dbo.fn_PremiumWithNoClaimDiscount(@NewPremium,1)
    WHERE PolicyID=@PolicyID;
  INSERT dbo.PolicyAudit(PolicyID,ActionName,Details)
    VALUES(@PolicyID,'Renewed',CONCAT('Renewed until ',CONVERT(varchar(10),@NewEndDate,120)));
  COMMIT TRANSACTION;
  SET @Renewed=1;
 END TRY
 BEGIN CATCH
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
GO

DECLARE @Renewed BIT;
EXEC dbo.usp_RenewPolicy @PolicyID=3,@NewEndDate='2028-02-15',
 @NewPremium=10000,@Renewed=@Renewed OUTPUT;
SELECT @Renewed AS RenewalSuccessful;
SELECT * FROM dbo.PolicyAudit ORDER BY AuditID DESC;

SELECT * FROM dbo.fn_RenewalQuotes(3);
