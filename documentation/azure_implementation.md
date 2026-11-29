
# Azure SQL Database Implementation

## 1. Overview

The Pixar Films relational database was successfully implemented in Microsoft Azure SQL Database using Transact-SQL (T-SQL).

The implementation followed the relational database design established during the data preparation phase. Six cleaned datasets were used to create and populate the database while maintaining data integrity through primary and foreign key constraints.

**Implementation Date:** November 28, 2026

## 2. Database Environment

| Component | Configuration |
|---|---|
| Platform | Microsoft Azure SQL Database |
| Subscription | Azure for Students |
| Database Name | PixarFilmsDB |
| Schema | dbo |
| Region | Canada Central |
| Pricing Tier | Free General Purpose |
| Query Language | T-SQL |
| Development Tool | Azure SQL Query Editor |
| Data Preparation Tool | Microsoft Power Query |

## 3. Database Implementation Process

The following steps were completed:

1. Created the PixarFilmsDB database using an existing Azure SQL logical server.
2. Applied the Azure SQL Database free offer.
3. Connected to the database through Azure SQL Query Editor.
4. Created six relational tables using CREATE TABLE statements.
5. Defined appropriate column data types.
6. Established primary and foreign key constraints.
7. Populated the tables using INSERT INTO statements generated from the cleaned datasets.
8. Executed validation queries to confirm record counts, key constraints, and foreign key enforcement.

## 4. Database Population and Record Count Validation

Following data insertion, SQL COUNT(*) queries were executed to verify that the imported record counts matched the cleaned datasets.

| Table | Expected Records | Actual Records | Validation |
|---|---:|---:|---|
| pixar_films | 28 | 28 | Passed |
| box_office | 28 | 28 | Passed |
| public_response | 28 | 28 | Passed |
| academy | 89 | 89 | Passed |
| genres | 204 | 204 | Passed |
| pixar_people | 260 | 260 | Passed |
| **Total** | **637** | **637** | **Passed** |

All six tables matched their expected record counts, confirming that no records were lost during the database population process based on row count validation.

## 5. Primary Key Validation

Six primary key constraints were verified using the INFORMATION_SCHEMA.TABLE_CONSTRAINTS system view.

| Table | Primary Key |
|---|---|
| pixar_films | film_id |
| box_office | film_id |
| public_response | film_id |
| academy | academy_id |
| genres | genre_id |
| pixar_people | personnel_id |

Primary keys enforce record uniqueness and prevent null values within the designated key columns.

## 6. Foreign Key Validation

Five foreign key constraints were established to connect the related tables to the central pixar_films table.

| Parent Table | Related Table | Foreign Key | Relationship |
|---|---|---|---|
| pixar_films | box_office | film_id | One-to-One |
| pixar_films | public_response | film_id | One-to-One |
| pixar_films | academy | film_id | One-to-Many |
| pixar_films | genres | film_id | One-to-Many |
| pixar_films | pixar_people | film_id | One-to-Many |

The implemented relationships follow the relational database design established during the data modeling phase.

For additional information, refer to the [Database Design Documentation](database_design.md).

## 7. Referential Integrity Validation

Foreign key enforcement was evaluated using the following SQL Server system catalog views:

- sys.foreign_keys
- sys.foreign_key_columns

The validation examined two important constraint properties:

- **IsDisabled:** Indicates whether a foreign key constraint is disabled.
- **IsNotTrusted:** Indicates whether SQL Server has verified the constraint against existing records.

| Related Table | IsDisabled | IsNotTrusted | Validation |
|---|---|---|---|
| academy | False | False | Passed |
| box_office | False | False | Passed |
| genres | False | False | Passed |
| pixar_people | False | False | Passed |
| public_response | False | False | Passed |

All five foreign key constraints were enabled and trusted, confirming that the existing records satisfied the established foreign key relationships.

## 8. SQL Scripts and Reproducibility

The SQL scripts used to implement and validate the database are available in the repository.

| Script | Description |
|---|---|
| [01_database_setup.sql](../sql/01_database_setup.sql) | Creates the relational tables, defines constraints, and populates the database. |
| [02_database_validation.sql](../sql/02_database_validation.sql) | Consolidates record count, key constraint, and referential integrity validation queries. |

These scripts support reproducibility and provide a documented implementation process.

## 9. Implementation Summary

| Validation Metric | Result |
|---|---|
| Tables Created | 6 |
| Unique Films | 28 |
| Total Records Imported | 637 |
| Primary Key Constraints | 6 |
| Foreign Key Constraints | 5 |
| Disabled Foreign Keys | 0 |
| Untrusted Foreign Keys | 0 |
| Record Count Discrepancies | 0 |

## 10. Conclusion

The Pixar Films relational database was successfully implemented in Microsoft Azure SQL Database.

Record count validation, primary key verification, and foreign key enforcement checks were completed successfully.

The database provides a structured foundation for the next phase of the project, which will focus on analytical T-SQL queries to investigate financial performance, critical reception, audience response, creative characteristics, and Academy Award recognition across Pixar films.

## Azure SQL Validation Evidence

### Record Count Validation

The following results confirm that all six tables were successfully populated with a combined total of 637 records.

![Azure SQL Record Count Validation](azure_record_validation.png)

### Primary and Foreign Key Validation

The database contains six primary key constraints and five foreign key constraints, consistent with the relational database design.

![Azure SQL Key Validation](azure_key_validation.png)

### Referential Integrity Validation

All five foreign key relationships reference the central `pixar_films` table through `film_id`.

The validation results confirm that all foreign key constraints are enabled and trusted, supporting referential integrity across the database.

![Azure SQL Referential Integrity](azure_referential_integrity.png)

