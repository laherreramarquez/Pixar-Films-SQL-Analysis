Pixar Films SQL Project — Progress Log
Team Members: Laura Herrera and Angel Colonia
Phase 1: Project Initialization
Date: November 18, 2026
Completed Activities
Received approval for the Pixar Films project topic and team.
Downloaded the original Pixar Films dataset from Maven Analytics.
Conducted an initial inspection of the dataset.
Created a GitHub repository to document project development.
Initial Dataset Findings
The dataset contains six data tables:
Table	Records
pixar_films	28
box_office	28
public_response	28
academy	89
genres	204
pixar_people	260
Total	637
An additional data dictionary contains 28 records describing the fields.
Challenges Identified
The dataset contains fewer than the approximately 1,000 records specified in the project instructions.
Data quality and table relationships require further investigation before importing into Azure SQL Database.
Next Steps
Confirm whether additional records are required.
Identify primary keys and relationships.
Plan the database structure.
Review the professor's Azure setup instructions.
Prepare the data for import into Azure SQL Database.

### November 28, 2026 — Data Transformation

#### pixar_films
- Renamed the number column to film_id.
- Verified column data types.
- Confirmed 28 unique film identifiers with no missing values or errors.

#### box_office
- Merged with pixar_films using film titles and a Left Outer Join.
- Added film_id to establish the proposed relationship.
- Confirmed 28 unique film IDs with no unmatched records.
- Removed the redundant film title column.
- Converted NA budget values to null.
- Standardized financial column data types.
- Reordered columns to place film_id first.

The original CSV files remain unchanged.

### Data Preparation and Database Design

**Date:** November 28, 2026

#### Completed Activities

- Imported the six original CSV files into Microsoft Power Query.
- Excluded the data dictionary from the relational model.
- Renamed the original number column to film_id in pixar_films.
- Merged the five related tables with pixar_films to obtain consistent foreign keys.
- Created surrogate primary keys for academy, genres, and pixar_people.
- Reviewed column data types, missing values, and key uniqueness.
- Loaded the six tables into Microsoft Power BI.
- Established and validated five active relationships.
- Created an Entity Relationship Diagram (ERD).
- Uploaded the ERD to GitHub and embedded it in database_design.md.

#### Relationship Validation

- 6 relational tables.
- 2 one-to-one relationships.
- 3 one-to-many relationships.
- All relationships use film_id.
- All five relationships are active.

#### Tools Used

- Microsoft Power BI
- Microsoft Power Query
- GitHub
- ChatGPT (technical guidance and documentation assistance)

#### Next Steps

- Complete the final data quality checks.
- Export the transformed tables for SQL import.
- Create the Azure SQL Database.
- Implement primary and foreign key constraints.
- Import and validate the prepared data.

### November 28, 2026 — Cleaned Dataset Validation

#### Completed Activities

- Verified all six cleaned CSV files after export.
- Confirmed that the expected column headers were preserved.
- Verified the primary and foreign key columns.
- Confirmed that the exported datasets retained their expected record counts.
- Reviewed the exported data for formatting inconsistencies.
- Confirmed that the original and cleaned datasets are stored separately in GitHub.

#### Outcome

The six cleaned datasets, containing a total of 637 records,
are ready for implementation in Azure SQL Database.

#### Next Steps

- Configure Azure SQL Database.
- Connect Azure SQL Database to Visual Studio Code.
- Create the relational database tables and constraints.
- Import the cleaned datasets.
- Validate the implemented database.

Phase 2: Azure Database Setup


Phase 3: T-SQL Analysis
To be updated when work begins.
Phase 4: Visualizations and Presentation
To be updated when work begins.
