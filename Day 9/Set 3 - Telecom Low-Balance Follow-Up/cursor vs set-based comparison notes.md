# Cursor vs Set-Based Processing and Timing

## Cursor approach
- Selects low-balance prepaid subscribers.
- Visits each subscriber individually.
- Inserts one notification per subscriber inside the loop.

## Set-based approach
- Uses one INSERT ... SELECT statement to insert notifications for all qualifying subscribers.
- Captures elapsed milliseconds with SYSDATETIME and DATEDIFF.

## Comparison
Set-based processing is generally faster and easier for SQL Server to optimize because it handles qualifying rows as a group. A cursor adds row-by-row loop overhead and is mainly appropriate when each row needs different sequential processing.

For a fair timing comparison, reset the notification rows between runs and repeat each test several times on the same data. Very small sample datasets may show 0 milliseconds due to timer resolution; use a larger dataset for meaningful measurements.
