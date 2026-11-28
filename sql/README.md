# SQL Scripts

This directory contains the T-SQL scripts used to implement and validate the Pixar Films relational database in Microsoft Azure SQL Database.

## Execution Order

| Script | Description |
|---|---|
| `01_database_setup.sql` | Creates six relational tables, defines primary and foreign key constraints, and inserts the cleaned dataset. |
| `02_database_validation.sql` | Validates record counts, key constraints, and referential integrity. |

## Database Environment

- **Platform:** Microsoft Azure SQL Database
- **Database:** PixarFilmsDB
- **Schema:** dbo
- **Total tables:** 6
- **Total records:** 637
- **Primary keys:** 6
- **Foreign keys:** 5

## Implementation Status

The database was successfully implemented on November 28, 2026. Record count reconciliation, key constraint verification, and foreign key relationship validation were completed successfully.
