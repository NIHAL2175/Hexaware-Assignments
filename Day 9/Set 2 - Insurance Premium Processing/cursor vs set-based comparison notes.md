# Cursor vs Set-Based Processing

## Cursor approach
- Reads expired policies one at a time.
- Updates each policy and inserts an audit record inside the loop.
- Useful when each row needs distinct procedural handling.

## Set-based approach
- Updates every qualifying policy in one statement.
- Uses the UPDATE OUTPUT clause to capture changed policy IDs.
- Inserts audit records for all changed rows together.

## Comparison
The set-based approach is generally shorter and more efficient because SQL Server can optimize work across multiple rows. A cursor performs row-by-row operations and adds loop overhead. Use a cursor only when the processing genuinely requires sequential, per-row logic.

The two examples are alternatives; run the cursor section first, then reset eligible test data if you want to compare both approaches on the same rows.

