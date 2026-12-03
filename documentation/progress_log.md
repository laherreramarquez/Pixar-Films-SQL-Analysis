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

## November 28, 2026 — Azure SQL Database Implementation

### Objectives
- Implement the relational database design in Microsoft Azure SQL Database.
- Populate the database using the six cleaned and transformed datasets.
- Establish and validate primary and foreign key constraints.
- Document the implementation process and validation results in GitHub.

### Tasks Completed
- Created the `PixarFilmsDB` database using the Azure for Students subscription and free Azure SQL Database offer.
- Utilized the existing Azure SQL logical server.
- Created six relational tables under the `dbo` schema.
- Defined six primary key constraints and five foreign key constraints.
- Successfully inserted 637 records using T-SQL.
- Validated record counts across all six tables.
- Verified that all five foreign key constraints are enabled and trusted.
- Created a dedicated `sql` directory in the GitHub repository.
- Uploaded the database setup and validation scripts.
- Created Azure SQL implementation documentation.
- Uploaded screenshots as supporting evidence of successful database validation.

### Database Validation Results

| Table | Record Count |
|---|---:|
| pixar_films | 28 |
| box_office | 28 |
| public_response | 28 |
| academy | 89 |
| genres | 204 |
| pixar_people | 260 |
| **Total** | **637** |

### Deliverables
- [Database Setup Script](../sql/01_database_setup.sql)
- [Database Validation Script](../sql/02_database_validation.sql)
- [SQL Scripts Documentation](../sql/README.md)
- [Azure SQL Implementation](azure_implementation.md)
- [Record Count Validation](azure_record_validation.png)
- [Primary and Foreign Key Validation](azure_key_validation.png)
- [Referential Integrity Validation](azure_referential_integrity.png)

### Outcome
The Pixar Films relational database was successfully implemented and populated in Microsoft Azure SQL Database. Record counts, primary keys, foreign keys, and foreign key enforcement were validated successfully.

The database is ready for exploratory data analysis and analytical T-SQL queries.

### Next Steps
- Conduct exploratory data analysis.
- Review and finalize the research questions.
- Develop analytical T-SQL queries.
- Apply advanced SQL techniques, including joins, CTEs, aggregate functions, and window functions.
- Create visualizations to communicate analytical findings.
- Document insights and conclusions.

**Status: Completed**



Phase 3: T-SQL Analysis
To be updated when work begins.
Phase 4: Visualizations and Presentation
To be updated when work begins.

---

## December 2, 2026 — Exploratory Data Analysis

### Completed Tasks

- Developed 12 analytical business questions.
- Created and tested 12 T-SQL queries in Azure SQL Database.
- Analyzed financial performance, audience reception,
  creative factors, and industry recognition.
- Reviewed and simplified SQL queries while maintaining
  course requirements.
- Documented analytical results and business findings.
- Developed an overall film performance ranking methodology.
- Uploaded 03_exploratory_data_analysis.sql to GitHub.
- Updated the SQL README and execution order.
- Identified four potential visualizations for the
  final presentation.

### SQL Concepts Implemented

- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- CASE and conditional aggregation
- Standard deviation
- Window functions
- Ranking functions
- Moving averages

### Key Analytical Findings

- Inside Out 2 generated the highest worldwide revenue.
- Toy Story achieved the highest revenue-to-budget ratio.
- Highly rated films generated greater average revenue
  than lower-rated films.
- Lee Unkrich demonstrated strong commercial performance
  and consistent audience ratings.
- Teen Comedy generated the highest average revenue
  among qualifying genre classifications.
- The Inside Out franchise demonstrated the highest
  average worldwide revenue.
- Coco and Brave achieved a 100% Academy Award win rate.
- Toy Story 3 ranked first under the proposed overall
  performance methodology.

### Next Steps

- Create and validate a SQL view.
- Develop a parameterized stored procedure with IF/ELSE.
- Create four analytical visualizations.
- Finalize project documentation.
- Develop the final presentation.
- Conduct final validation against project requirements.

### Project Status

Database implementation and exploratory data analysis
are complete. Advanced SQL implementation, visualization,
and presentation development remain pending.

---

## December 2, 2026 — Database View Implementation

### Completed Tasks

- Created 04_database_views.sql.
- Implemented dbo.vFilmPerformance in Azure SQL Database.
- Consolidated film information, financial metrics,
  and public reception data into a reusable view.
- Validated record counts and uniqueness.
- Confirmed correct handling of missing production budgets.
- Executed a practical business demonstration query.
- Uploaded the SQL script and supporting validation
  screenshots to GitHub.

### Validation Results

- Total records: 28
- Unique films: 28
- Duplicate records: 0
- Missing budget handling: Passed
- Business demonstration: 9 qualifying films

### Key Findings

Nine Pixar films achieved an IMDb score of at least
8.0 and worldwide revenue exceeding $500 million.

Toy Story 3 generated the highest worldwide revenue
among qualifying films, while Finding Nemo achieved
the highest revenue-to-budget ratio of 9.27.

### Supporting Evidence

- [Record Count Validation](azure_view_validation.png)
- [Missing Budget Validation](azure_view_null_validation.png)
- [Business Query Results](azure_view_query_results.png)

### Next Steps

- Develop a parameterized stored procedure with IF/ELSE.
- Create four analytical visualizations.
- Finalize project documentation.
- Develop the final presentation.
- Conduct final project validation.

**Project Status:** Database implementation, exploratory
data analysis, and database view implementation completed.

---

## December 2, 2026 — Stored Procedure Implementation

### Completed Tasks

- Created 05_stored_procedures.sql.
- Implemented dbo.uspGetFilmPerformance in Azure SQL
  Database.
- Incorporated a user-defined IMDb rating parameter.
- Implemented IF/ELSE conditional logic for input
  validation.
- Integrated the previously created database view.
- Successfully executed four validation tests.
- Uploaded the SQL script and supporting screenshots
  to GitHub.
- Updated the SQL README and execution order.

### Validation Results

- Minimum IMDb score of 8.0: 11 films.
- Minimum IMDb score of 7.0: 24 films.
- Invalid IMDb score of 11.0: Validation message.
- Minimum IMDb score of 10.0: No matching records.

All four validation tests passed successfully,
confirming that both IF and ELSE branches function
as intended.

### Business Value

The stored procedure allows analysts to dynamically
retrieve film performance based on different audience
rating thresholds without rewriting SQL queries.

### Supporting Evidence

- [Valid Input](azure_procedure_valid_input.png)
- [Dynamic Parameter](azure_procedure_parameter_test.png)
- [Invalid Input](azure_procedure_invalid_input.png)
- [No Matching Records](azure_procedure_no_results.png)

### Next Steps

- Create four analytical visualizations.
- Finalize project documentation.
- Develop and rehearse the final presentation.
- Conduct final validation against project requirements.
- Prepare the final submission.

**Project Status:** All planned technical SQL
implementation and validation tasks are complete.
Visualization and presentation development remain
pending.

## Data Visualization and Business Insights

**Date:** December 2, 2026  
**Status:** Completed

### Activities Completed

- Exported validated T-SQL analytical query results from Microsoft Azure SQL Database.
- Imported and formatted query results in Microsoft Excel.
- Developed four analytical visualizations to communicate key business findings.
- Applied consistent formatting, chart titles, axis labels, data labels, and analytical interpretations.
- Created a dedicated `visualizations/` directory in the GitHub repository.
- Uploaded all four visualization images and the Excel workbook.
- Created a visualization README documenting the methodology and key findings.

### Completed Visualizations

| SQL Query | Visualization | Chart Type |
|---|---|---|
| Query 4 | Historical Worldwide Revenue Trends | Line Chart |
| Query 7 | Audience Ratings and Revenue | Column Chart |
| Query 10 | Franchise Performance | Horizontal Bar Chart |
| Query 12 | Overall Film Performance | Horizontal Bar Chart |

### Key Findings

- Pixar experienced a significant decline in box office revenue between 2020 and 2022, followed by a strong recovery in 2024.
- Highly and moderately rated films generated similar average revenue, while lower-rated films earned substantially less.
- All six franchise groups generated higher average worldwide revenue than standalone films.
- Toy Story 3 achieved the highest overall ranking based on financial performance, audience ratings, and Academy Award recognition.

### Outcome

Successfully completed the four required analytical visualizations. The visualizations translate SQL query results into meaningful business insights and support the final project presentation.

### Next Steps

- Update the main project README.
- Prepare the final project presentation.
- Conduct a final audit against the project requirements.
- Verify repository organization and documentation.
- Complete the final project submission.

---

## December 3, 2026 — Final Presentation and Project Review

### Completed Activities

- Reviewed the final project requirements.
- Verified database implementation and validation results.
- Reviewed all 12 analytical T-SQL queries.
- Confirmed successful implementation of the database
  view and parameterized stored procedure.
- Verified all four analytical visualizations.
- Developed the final eight-slide PowerPoint presentation.
- Organized presentation content around business goals,
  analytical findings, and SQL concepts.
- Prepared speaking notes and live SQL demonstrations.
- Reviewed presentation findings for consistency with
  database query results.
- Uploaded the final presentation to GitHub.

### Final Project Summary

| Deliverable | Result |
|---|---|
| Database tables | 6 |
| Total database records | 637 |
| Primary keys | 6 |
| Foreign keys | 5 |
| Analytical SELECT queries | 12 |
| Database views | 1 |
| Stored procedures | 1 |
| Analytical visualizations | 4 |
| Presentation slides | 8 |

### Remaining Activities

- Rehearse the presentation with both team members.
- Confirm presentation duration remains under 10 minutes.
- Prepare for the live SQL demonstrations and Q&A.
- Verify final submission requirements.
- Submit the GitHub repository URL and team member
  names through Canvas.

### Project Status

All planned technical development, analytical work,
visualizations, documentation, and presentation
materials have been completed. Final rehearsal,
presentation delivery, and submission remain pending.
