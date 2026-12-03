# Pixar Films: Data Analysis Using T-SQL and Azure

**Team Members:** Laura Herrera & Angel Colonia

**Project:** Final Project — Azure SQL Database, T-SQL & GitHub

## 1. Project Overview

Pixar Animation Studios has produced animated films that have influenced the entertainment industry for decades. Through this project, we aim to explore Pixar's film history and identify patterns in financial performance, audience reception, critical ratings, and Academy Award recognition.

Using Microsoft Azure SQL Database and T-SQL, we will analyze a relational database containing information about Pixar films. Our findings will be presented through SQL queries, data visualizations, and a final presentation.

## 2. Data Source

**Dataset:** Pixar Films

**Source:** [Maven Analytics — Pixar Films](https://mavenanalytics.io/data-playground/pixar-films)

The downloaded dataset contains six related data tables and one data dictionary.

| Table | Description |
|---|---|
| pixar_films | Film titles, release dates, runtimes, and ratings |
| box_office | Production budgets and box office revenue |
| public_response | Rotten Tomatoes, Metacritic, IMDb, and CinemaScore |
| academy | Academy Award categories and outcomes |
| genres | Film genres and subgenres |
| pixar_people | Directors, musicians, writers, and other contributors |

The six data tables contain 637 records in total. We will review the dataset's structure and determine whether additional data is needed to meet the project's size requirements.

## 3. Research Objectives

Our analysis will focus on four main objectives:

**Objective 1: Financial Performance**
- Identify Pixar's highest-grossing films.
- Compare production budgets with worldwide box office revenue.
- Explore changes in financial performance over time.

**Objective 2: Audience and Critical Reception**
- Compare audience ratings and critic scores.
- Investigate relationships between film ratings and box office success.

**Objective 3: Film Characteristics**
- Explore performance differences across film genres.
- Examine the contributions of directors and other film personnel.

**Objective 4: Historical Trends and Recognition**
- Analyze trends across Pixar's release history.
- Examine Academy Award nominations and wins.

## 4. Tools and Technologies

- **Microsoft Azure SQL Database:** Database hosting and management
- **T-SQL:** Data analysis and querying
- **Visual Studio Code:** SQL development and execution
- **GitHub:** Version control and project documentation
- **Excel or DBCode:** Data visualizations
- **PowerPoint:** Final project presentation

## 5. Project Requirements

The project will include:

- At least 12 original T-SQL SELECT queries
- JOIN operations and other techniques covered in class
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- At least one SQL view
- At least one stored procedure with IF/ELSE
- At least four visualizations
- A final presentation of findings

## 6. ## Project Status

### Completed

- [x] Project topic and business objectives
- [x] Dataset collection and preparation
- [x] Data quality assessment
- [x] Relational database design
- [x] Entity Relationship Diagram (ERD)
- [x] Microsoft Azure SQL Database implementation
- [x] Database validation and referential integrity
- [x] Development of 12 analytical SQL queries
- [x] Exploratory data analysis and findings
- [x] SQL view
- [x] Parameterized stored procedure with IF/ELSE
- [x] Four analytical visualizations
- [x] Final project documentation
- [x] Final presentation

### Remaining Deliverables

- [ ] Final validation and submission

For a detailed history of project development, see the
[Project Progress Log](documentation/progress_log.md).

## 7. Data Analysis and Findings

## Exploratory Data Analysis

The project includes 12 analytical SQL queries developed
and executed using T-SQL in Microsoft Azure SQL Database.

The analysis addresses four primary business categories:

| Category | Analytical Focus | Queries |
|---|---|---|
| Financial Performance | Revenue, budget efficiency, international markets, and historical trends | 1–4 |
| Audience and Critical Reception | Review scores, rating differences, and commercial performance | 5–7 |
| Creative and Production Factors | Directors, genres, and franchise performance | 8–10 |
| Industry Recognition and Overall Success | Academy Awards and overall film rankings | 11–12 |

### SQL Techniques Implemented

- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements and conditional aggregation
- Standard deviation
- Window functions (RANK, DENSE_RANK, LAG)
- Moving averages

[View the Exploratory Data Analysis SQL Script](sql/03_exploratory_data_analysis.sql)

## Stored Procedure Implementation

A parameterized stored procedure,
`dbo.uspGetFilmPerformance`, was developed to retrieve
film performance based on a user-defined minimum IMDb
score.

The procedure incorporates IF/ELSE conditional logic
to validate user input and utilizes the existing
database view to simplify data retrieval.

### Validation Summary

- Successful execution with valid parameters.
- Dynamic filtering based on user input.
- Correct handling of invalid rating values.
- Correct handling of searches with no matching films.
- All four validation tests passed.

[View the Stored Procedure SQL Script](sql/05_stored_procedures.sql)

## Key Analytical Findings

| Analytical Area | Key Finding |
|---|---|
| Total Worldwide Revenue | Approximately $17.04 billion across 28 films |
| Highest-Grossing Film | Inside Out 2 ($1.70 billion) |
| Production Efficiency | Toy Story generated 13.15 times its production budget in worldwide revenue |
| Audience Reception | Highly rated films generated greater average revenue than lower-rated films |
| Director Performance | Lee Unkrich achieved the highest average IMDb score and worldwide revenue among qualifying directors |
| Genre Performance | Teen Comedy generated the highest average worldwide revenue among qualifying classifications |
| Franchise Performance | The Inside Out franchise achieved the highest average worldwide revenue |
| Academy Award Recognition | Coco and Brave achieved a 100% nomination-to-win rate |
| Overall Performance | Toy Story 3 ranked first under the proposed multidimensional ranking methodology |

The findings demonstrate that commercial success,
audience reception, and industry recognition do not
always align. Evaluating multiple performance indicators
provides a more comprehensive understanding of film success.

## 8. Visualizations

Four analytical visualizations were developed in Microsoft Excel using validated T-SQL query results from the Azure SQL database. These visualizations communicate key business insights across financial performance, audience reception, franchise development, and industry recognition.

### 1. Historical Worldwide Revenue Trends

**SQL Query 4 — Financial Performance Over Time**

![Worldwide Revenue Trends](visualizations/01_worldwide_revenue_trends.png)

Pixar experienced a significant decline in box office revenue between 2020 and 2022, followed by a strong recovery with Inside Out 2 reaching $1.70 billion in worldwide revenue in 2024.

### 2. Audience Ratings and Revenue

**SQL Query 7 — Audience Reception and Commercial Performance**

![Audience Ratings and Revenue](visualizations/02_audience_ratings_revenue.png)

Highly and moderately rated films generated similar average worldwide revenue, while lower-rated films earned substantially less.

### 3. Franchise Performance

**SQL Query 10 — Franchise Commercial Performance**

![Franchise Performance](visualizations/03_franchise_performance.png)

All six franchise groups generated higher average worldwide revenue than standalone films. Inside Out led with an average of $1.28 billion per film.

### 4. Overall Film Performance

**SQL Query 12 — Multidimensional Performance Ranking**

![Overall Film Performance](visualizations/04_overall_film_performance.png)

Toy Story 3 achieved the highest overall ranking, followed by Coco, based on an equally weighted combination of worldwide revenue, IMDb ratings, and Academy Award wins.

### Visualization Resources

- [Visualization Documentation](visualizations/README.md)
- [Excel Workbook and Analytical Data](visualizations/Pixar_Analytical_Visualizations.xlsx)
- [T-SQL Analytical Queries](sql/03_exploratory_data_analysis.sql)

## Final Presentation

Our final presentation, Pixar Films: Beyond the Box Office,
summarizes the project's analytical objectives, database
implementation, key findings, visualizations, SQL techniques,
and business recommendations.

- [Final PowerPoint Presentation](presentation/Pixar_Final_Presentation.pptx)
- [Presentation Overview](presentation/README.md)

The presentation highlights the relationship between
commercial performance, audience reception, franchise
development, and Academy Award recognition.

## 9. References

- [Maven Analytics — Pixar Films Dataset](https://mavenanalytics.io/data-playground/pixar-films)

Additional sources will be added as needed.

---

## Generative AI Disclosure

ChatGPT was used during project development to assist with:

- Database conversion and implementation guidance.
- Database view and stored procedure implementation guidance.
- Analytical interpretation and visualization guidance.
- GitHub documentation and presentation drafting.

The project team executed and validated the SQL queries
in Microsoft Azure SQL Database and reviewed the
resulting analytical findings.

**Project Contributors:** Laura Herrera and Angel Colonia
