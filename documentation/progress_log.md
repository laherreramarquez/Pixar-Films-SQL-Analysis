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
Phase 2: Azure Database Setup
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

Phase 3: T-SQL Analysis
To be updated when work begins.
Phase 4: Visualizations and Presentation
To be updated when work begins.
