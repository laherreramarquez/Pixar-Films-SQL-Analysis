Data Quality Assessment
1. Purpose
Before importing the Pixar Films dataset into Microsoft Azure SQL Database, a preliminary data quality assessment was conducted to identify potential issues affecting the accuracy, consistency, and reliability of the analysis.
2. Assessment Criteria
The dataset was evaluated based on the following data quality dimensions:
Completeness: Identification of missing or null values.
Uniqueness: Identification of duplicate records.
Consistency: Evaluation of consistent values across related tables.
Referential Integrity: Verification of relationships between film records.
Validity: Evaluation of appropriate data formats and values.
3. Preliminary Data Quality Findings
Table	Original Records	Duplicate Rows	Missing Values
pixar_films	28	0	0
box_office	28	0	1
public_response	28	0	3
academy	89	0	0
genres	204	0	0
pixar_people	260	7	0
Total	637	7	4
4. Proposed Data Cleaning Decisions
Missing Values
Missing production budget and CinemaScore values will be represented as NULL in the SQL database to avoid introducing inaccurate information.
Duplicate Records
Potential duplicate personnel records will be reviewed before removal. Records representing different roles performed by the same individual will be preserved.
Referential Integrity
Film titles will be used to establish the initial mapping between tables. A consistent film identifier will be considered to support relational database design.
Data Standardization
Column names, data types, date formats, and numerical values will be standardized before importing the data into Azure SQL Database.
5. Dataset Scope and Limitations
The project will retain the six original data tables provided by Maven Analytics. No supplementary or artificially generated records will be added.
Missing financial and rating information may affect certain analytical results. These limitations will be considered when interpreting the findings.
6. Data Cleaning Log
Action	Status
Preliminary missing value assessment	Completed
Preliminary duplicate assessment	Completed
Review and removal of redundant records	Pending
Standardize column names	Pending
Assign SQL data types	Pending
Establish primary and foreign keys	Pending
Validate cleaned dataset	Pending

## Post-Transformation Data Validation

**Date:** November 28, 2026

### Table Structure

| Table | Expected Records | Primary Key | Foreign Key |
|---|---:|---|---|
| pixar_films | 28 | film_id | N/A |
| box_office | 28 | film_id | film_id |
| public_response | 28 | film_id | film_id |
| academy | 89 | academy_id | film_id |
| genres | 204 | genre_id | film_id |
| pixar_people | 260 | personnel_id | film_id |
| **Total** | **637** | | |

### Improvements Implemented

- Standardized film identifiers across all six tables.
- Established unique identifiers for tables containing multiple records per film.
- Reviewed and standardized column data types.
- Removed redundant film title columns after merging.
- Validated relationship cardinalities in Power BI.
- Preserved the original CSV files for reproducibility.

### Remaining Validation

- Confirm that missing-value placeholders have been converted to null where appropriate.
- Review potential duplicate assignments.
- Verify final record counts after importing into Azure SQL.
- Validate referential integrity through SQL constraints.

### Dataset Limitations

The original dataset contains 637 records across six tables. Missing financial and audience response information may limit certain analyses.


