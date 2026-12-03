/*
Project: Pixar Films SQL Analysis
Course: CAP2761C
Script: 04_database_views.sql

Purpose:
Create a reusable database view combining film information,
financial performance, and public reception metrics.

Class Reference:
Lecture 11 - Part 2: Creating Database Views
*/

-- Step 1: Drop the view if it already exists

DROP VIEW IF EXISTS dbo.vFilmPerformance;
GO

-- Step 2: Create the view

CREATE VIEW dbo.vFilmPerformance
AS
SELECT
    pf.film_id AS FilmID,
    pf.film AS Film,
    pf.release_date AS ReleaseDate,
    YEAR(pf.release_date) AS ReleaseYear,
    pf.run_time AS Runtime,
    bo.budget AS ProductionBudget,
    bo.box_office_worldwide AS WorldwideRevenue,
    pr.imdb_score AS IMDbScore,
    pr.metacritic_score AS MetacriticScore,
    pr.rotten_tomatoes_score AS RottenTomatoesScore,

    ROUND(bo.box_office_worldwide * 1.0 /
        NULLIF(bo.budget, 0), 2) AS RevenueBudgetRatio

FROM dbo.pixar_films AS pf
INNER JOIN dbo.box_office AS bo
    ON pf.film_id = bo.film_id
INNER JOIN dbo.public_response AS pr
    ON pf.film_id = pr.film_id;
GO

/*
Business question: Which highly rated Pixar films generated more than $500 million in worldwide revenue? */
-- Step 5: Query the view

SELECT
    Film,
    ReleaseYear,
    WorldwideRevenue,
    IMDbScore,
    RevenueBudgetRatio
FROM dbo.vFilmPerformance
WHERE IMDbScore >= 8.0
    AND WorldwideRevenue > 500000000
ORDER BY WorldwideRevenue DESC;

/*
We created a database view called vFilmPerformance to consolidate financial information, 
film characteristics, and audience ratings from three related tables. This provides a 
reusable dataset that simplifies future analytical queries by eliminating the need to repeatedly 
join the same tables.

To demonstrate its functionality, we queried the view to identify highly rated films that 
generated more than $500 million in worldwide revenue.

The database view successfully identified nine Pixar films with an IMDb score of at least 8.0 
and worldwide revenue exceeding $500 million. Toy Story 3 generated the highest revenue at 
approximately $1.07 billion, while Finding Nemo demonstrated the greatest production budget efficiency, 
generating 9.27 times its budget in worldwide revenue. Coco and WALL-E achieved the highest audience ratings 
of 8.4. These results demonstrate how a reusable database view simplifies financial and audience performance 
analysis. */

-- Validation database view

-- Record count validation

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT FilmID) AS UniqueFilms
FROM dbo.vFilmPerformance;

-- Final validation — Missing budget handling
SELECT
    Film,
    ProductionBudget,
    RevenueBudgetRatio
FROM dbo.vFilmPerformance
WHERE ProductionBudget IS NULL;

/*
Validation Findings:

The vFilmPerformance view successfully returned 28 records
representing 28 unique Pixar films, confirming that the
joins did not introduce duplicate records.

The view correctly preserved Luca's missing production
budget and returned NULL for its revenue-to-budget ratio.

The business demonstration identified nine films with
an IMDb score of at least 8.0 and worldwide revenue
exceeding $500 million.

All view validation tests passed successfully.
*/