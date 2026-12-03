/*
Project: Pixar Films SQL Analysis
Course: CAP2761C
Script: 05_stored_procedures.sql

Purpose:
Create a parameterized stored procedure that retrieves
film performance based on a minimum IMDb score.

Class Reference:
Lecture 10 - Part 3: Conditional Logic with IF/ELSE
Lecture 10 - Part 5: Stored Procedures
*/


DROP PROCEDURE IF EXISTS dbo.uspGetFilmPerformance;
GO



CREATE PROCEDURE dbo.uspGetFilmPerformance
    @MinimumIMDbScore DECIMAL(3,1)

AS
BEGIN

    IF @MinimumIMDbScore BETWEEN 0 AND 10
    BEGIN
        SELECT
            Film,
            ReleaseYear,
            IMDbScore,
            WorldwideRevenue,
            RevenueBudgetRatio
        FROM dbo.vFilmPerformance
        WHERE IMDbScore >= @MinimumIMDbScore
        ORDER BY IMDbScore DESC, WorldwideRevenue DESC;
    END

    ELSE
    BEGIN
        SELECT 'Please enter an IMDb score between 0 and 10.'
            AS Message;
    END

END;
GO

-- Test 1: Valid IMDb score

EXEC dbo.uspGetFilmPerformance
    @MinimumIMDbScore = 8.0;
    
    -- Test 2: Change the minimum IMDb score

EXEC dbo.uspGetFilmPerformance
    @MinimumIMDbScore = 7.0;

    -- Test 3: Invalid IMDb score

EXEC dbo.uspGetFilmPerformance
    @MinimumIMDbScore = 11.0;

-- Test 4: Valid score with no qualifying films

EXEC dbo.uspGetFilmPerformance
    @MinimumIMDbScore = 10.0;    

    /* We developed a parameterized stored procedure that allows users to retrieve Pixar films 
    based on a minimum IMDb score. The procedure incorporates IF/ELSE conditional logic to validate 
    the user's input and prevent invalid searches.

By utilizing our previously created database view, the procedure eliminates repetitive joins and 
provides a reusable, efficient way to retrieve financial and audience performance information 
without rewriting SQL queries.

/*
Validation Findings:

The stored procedure dbo.uspGetFilmPerformance
successfully passed all four validation tests.

A minimum IMDb score of 8.0 returned 11 films,
while a score of 7.0 returned 24 films.

An invalid score of 11.0 correctly triggered the
ELSE branch and returned a validation message.

A valid score of 10.0 returned no records because
no films met the specified threshold.

These results confirm that the procedure dynamically
responds to user input, correctly implements IF/ELSE
conditional logic, and successfully utilizes the
vFilmPerformance database view.

All validation tests passed successfully.
*/