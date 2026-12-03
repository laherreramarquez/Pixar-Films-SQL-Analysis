# SQL Scripts

This directory contains the T-SQL scripts used to implement,
validate, and analyze the Pixar Films relational database
in Microsoft Azure SQL Database.

## Execution Order

| Script | Description |
|---|---|
| `01_database_setup.sql` | Creates six relational tables, defines primary and foreign key constraints, and inserts the cleaned dataset. |
| `02_database_validation.sql` | Validates record counts, key constraints, and referential integrity. |
| `03_exploratory_data_analysis.sql` | Contains 12 analytical queries evaluating financial performance, audience reception, creative factors, and industry recognition. |
| `04_database_views.sql` | Creates and validates a reusable database view combining film information, financial performance, and public reception metrics. |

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

## Exploratory Data Analysis

The exploratory data analysis script contains 12 analytical
queries organized into four business categories.

| Category | Queries |
|---|---|
| Financial Performance | 1–4 |
| Audience and Critical Reception | 5–7 |
| Creative and Production Factors | 8–10 |
| Industry Recognition and Overall Success | 11–12 |

### SQL Concepts Demonstrated

- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements
- Conditional aggregation
- Standard deviation
- Window functions
- Ranking functions
- Moving averages

All 12 analytical queries have been executed and tested
in Microsoft Azure SQL Database.
## Database View

### dbo.vFilmPerformance

The database view consolidates information from three
related tables:

- pixar_films
- box_office
- public_response

The view simplifies analytical queries by eliminating
the need to repeatedly join these tables.

### SQL Concepts Demonstrated

- CREATE VIEW
- DROP VIEW IF EXISTS
- INNER JOIN
- Column aliases
- Calculated columns
- NULLIF
- ROUND

### Validation Results

| Validation | Result |
|---|---|
| Total records | 28 |
| Unique films | 28 |
| Duplicate records | 0 |
| Missing budget handling | Passed |
| Business demonstration | 9 qualifying films |

**Class Reference:** Lecture 11, Part 2 — Creating
Database Views.

**Status:** Successfully implemented and validated
in Microsoft Azure SQL Database.
