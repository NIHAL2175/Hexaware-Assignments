USE Day9_InsuranceDB;
GO

DECLARE @PolicyID INT;
DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
 SELECT PolicyID FROM dbo.Policies
 WHERE EndDate<CONVERT(date,GETDATE()) AND PolicyStatus<>'Lapsed';
OPEN policy_cursor;
FETCH NEXT FROM policy_cursor INTO @PolicyID;
WHILE @@FETCH_STATUS=0
BEGIN
 UPDATE dbo.Policies SET PolicyStatus='Lapsed' WHERE PolicyID=@PolicyID;
 INSERT dbo.PolicyAudit(PolicyID,ActionName,Details)
 VALUES(@PolicyID,'Marked Lapsed','Policy expired; status updated by cursor.');
 FETCH NEXT FROM policy_cursor INTO @PolicyID;
END;
CLOSE policy_cursor;
DEALLOCATE policy_cursor;
GO

DECLARE @Changed TABLE(PolicyID INT);
UPDATE dbo.Policies
 SET PolicyStatus='Lapsed'
 OUTPUT inserted.PolicyID INTO @Changed(PolicyID)
 WHERE EndDate<CONVERT(date,GETDATE()) AND PolicyStatus<>'Lapsed';

INSERT dbo.PolicyAudit(PolicyID,ActionName,Details)
SELECT PolicyID,'Marked Lapsed','Policy expired; status updated set-wise.'
FROM @Changed;

SELECT * FROM dbo.PolicyAudit ORDER BY AuditID DESC;
