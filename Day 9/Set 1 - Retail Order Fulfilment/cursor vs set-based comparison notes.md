# Cursor vs Set-Based Processing

## Cursor approach
- Processes one qualifying order at a time.
- Useful when each row needs individual procedural handling.
- Requires cursor declaration, opening, fetching, closing, and deallocation.
- Usually has more overhead when many rows must be processed.

## Set-based approach
- Uses one `INSERT ... SELECT` statement for all qualifying orders.
- SQL Server can optimize the operation as a set.
- Usually simpler, shorter, and faster for bulk changes.
- Preferred when the same operation can be applied to many rows.
