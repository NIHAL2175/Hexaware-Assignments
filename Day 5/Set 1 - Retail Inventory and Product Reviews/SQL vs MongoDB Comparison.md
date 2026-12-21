# SQL Server vs MongoDB – Basic Operations

| Operation | SQL Server | MongoDB |
|---|---|---|
| Create structure | `CREATE TABLE` | `db.createCollection()` |
| Insert | `INSERT INTO` | `insertOne()` / `insertMany()` |
| Read | `SELECT ... WHERE` | `find()` |
| Update | `UPDATE ... SET ... WHERE` | `updateOne()` / `updateMany()` |
| Delete | `DELETE ... WHERE` | `deleteOne()` / `deleteMany()` |
| Relationships | Primary and foreign keys | References or embedded documents |
| Validation | Data types, PK, FK, CHECK, UNIQUE, DEFAULT | JSON Schema validator and query operators |

