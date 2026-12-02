-- =====================================================
-- Project: Pixar Films SQL Analysis
-- Script: 03_exploratory_data_analysis.sql
-- Authors: Laura Herrera and Angel Colonia
-- Database: PixarFilmsDB
-- Platform: Microsoft Azure SQL Database
-- Purpose: Explore financial performance, public
--          reception, Academy Awards, genres, and
--          film production trends.
-- =====================================================


-- SECTION 1: INITIAL DATA EXPLORATION

/*Category I — Financial performance

Goal: Understand Pixar's commercial performance, budget efficiency, revenue distribution, and historical growth.

Query 1. Which Pixar films have contributed the most to the studio's total worldwide box office revenue?*/
--------------------------------
    SELECT
    pf.film AS film,
    YEAR(pf.release_date) AS ReleaseYear,
    bo.box_office_worldwide AS WorldwideRevenue,

    SUM(bo.box_office_worldwide) OVER ()
        AS TotalStudioRevenue,

    CAST(bo.box_office_worldwide * 100.0 /
        SUM(bo.box_office_worldwide) OVER ()
        AS DECIMAL(5,2)) AS RevenueContributionPct,

    RANK() OVER (ORDER BY bo.box_office_worldwide DESC)
        AS RevenueRank

FROM dbo.pixar_films AS pf

INNER JOIN dbo.box_office AS bo
    ON pf.film_id = bo.film_id

ORDER BY RevenueRank ASC;

/* What each column tells us

film:Identifies the individual Pixar film.
ReleaseYear:Provides historical context for the film's performance.
WorldwideRevenue:Shows how much the individual film grossed worldwide.
TotalStudioRevenue:Shows the combined worldwide gross of $17,042,600,936.
RevenueContributionPct:Measures how much each film contributed to the combined gross.
RevenueRank	Identifies:the film's financial position relative to other Pixar films.

For example, Inside Out 2 generated $1,698,030,965, representing 9.96% of the combined worldwide box office gross in our dataset.*/

--Query 2. Which Pixar films generated the greatest box office revenue relative to their production budgets?

SELECT
    pf.film AS Film,
    bo.budget AS ProductionBudget,
    bo.box_office_worldwide AS WorldwideRevenue,
    bo.box_office_worldwide - bo.budget AS GrossBudgetDifference,

    CAST(bo.box_office_worldwide * 1.0 /
        NULLIF(bo.budget, 0)
        AS DECIMAL(10,2)) AS RevenueBudgetRatio

FROM dbo.pixar_films AS pf
INNER JOIN dbo.box_office AS bo
    ON pf.film_id = bo.film_id

WHERE bo.budget > 0
    AND bo.box_office_worldwide IS NOT NULL

ORDER BY RevenueBudgetRatio DESC;

/*Our results demonstrate that the highest-grossing films are not necessarily the most financially efficient. 
While Inside Out 2 ranked first in Query 1, Toy Story takes first place in Query 2.*/

--Query 3. Which Pixar films rely most heavily on international box office revenue?

SELECT
    pf.film AS Film,
    bo.box_office_us_canada AS DomesticRevenue,
    bo.box_office_other AS InternationalRevenue,
    bo.box_office_worldwide AS WorldwideRevenue,

    CAST(bo.box_office_us_canada * 100.0 /
        NULLIF(bo.box_office_worldwide, 0)
        AS DECIMAL(5,2)) AS DomesticRevenuePct,

    CAST(bo.box_office_other * 100.0 /
        NULLIF(bo.box_office_worldwide, 0)
        AS DECIMAL(5,2)) AS InternationalRevenuePct,

    CASE
    WHEN bo.box_office_other > bo.box_office_us_canada
        THEN 'International'
    WHEN bo.box_office_us_canada > bo.box_office_other
        THEN 'Domestic'
    ELSE 'Balanced'
END AS DominantMarket

FROM dbo.pixar_films AS pf
INNER JOIN dbo.box_office AS bo
    ON pf.film_id = bo.film_id

WHERE bo.box_office_worldwide > 0

ORDER BY InternationalRevenuePct DESC;

/*Film	Identifies the individual Pixar film.
DomesticRevenue: Box office gross from the United States and Canada.
InternationalRevenue:Box office gross from other markets.
WorldwideRevenue:Total reported worldwide box office gross.
DomesticRevenuePct:Percentage generated domestically.
InternationalRevenuePct:Percentage generated internationally.
DominantMarket:	Classification based on which market generated more revenue.

The results show that Soul, Luca, and Turning Red had the highest international revenue percentages at
99.22%, 97.41%, and 93.59%, respectively, although these figures may have been influenced by their
streaming release strategies during the COVID-19 pandemic. Coco also demonstrated strong international
performance, generating 74.17% of its worldwide box office revenue internationally. However, Inside Out 2
generated over $1 billion internationally despite having a lower percentage of 61.54%, demonstrating that
greater dependence on international markets does not necessarily translate into higher international revenue.*/


--Query 4. How has Pixar's financial performance evolved from one film release to the next?

SELECT
    pf.film AS Film,
    pf.release_date AS ReleaseDate,
    bo.box_office_worldwide AS WorldwideRevenue,

    LAG(bo.box_office_worldwide) OVER (ORDER BY pf.release_date)
        AS PreviousFilmRevenue,

    bo.box_office_worldwide - LAG(bo.box_office_worldwide)
        OVER (ORDER BY pf.release_date) AS RevenueChange,

    CAST(
        (bo.box_office_worldwide - LAG(bo.box_office_worldwide)
        OVER (ORDER BY pf.release_date)) * 100.0 /
        NULLIF(LAG(bo.box_office_worldwide)
        OVER (ORDER BY pf.release_date), 0)
        AS DECIMAL(10,2)) AS RevenueChangePct,

    AVG(CAST(bo.box_office_worldwide AS DECIMAL(18,2))) OVER (
        ORDER BY pf.release_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS MovingAverageRevenue

FROM dbo.pixar_films AS pf
INNER JOIN dbo.box_office AS bo
    ON pf.film_id = bo.film_id

ORDER BY pf.release_date;

--These findings demonstrate that individual declines do not necessarily indicate a long-term decline in commercial performance.

/*Category II — Critical and audience reception

Goal: Understand how Pixar films are evaluated and whether critical acclaim aligns with commercial success.

Query 5. Which Pixar films received above-average ratings across multiple review platforms?*/

SELECT
    pf.film AS Film,
    pr.rotten_tomatoes_score AS RottenTomatoesScore,
    pr.metacritic_score AS MetacriticScore,
    pr.imdb_score AS IMDbScore

FROM dbo.pixar_films AS pf
INNER JOIN dbo.public_response AS pr
    ON pf.film_id = pr.film_id

WHERE pr.rotten_tomatoes_score > (
    SELECT AVG(rotten_tomatoes_score* 1.0)
    FROM dbo.public_response
)
AND pr.metacritic_score > (
    SELECT AVG(metacritic_score* 1.0)
    FROM dbo.public_response
)
AND pr.imdb_score > (
    SELECT AVG(imdb_score)
    FROM dbo.public_response
)

ORDER BY IMDbScore DESC;

/*The results show that 13 out of 28 Pixar films (46.43%) received above-average ratings across all three review platforms:
Rotten Tomatoes, Metacritic, and IMDb. WALL-E and Coco achieved the highest IMDb score of 8.4,
while Toy Story and Toy Story 2 received perfect Rotten Tomatoes scores of 100%,
and Ratatouille achieved the highest Metacritic score of 96 among the qualifying films.
These findings demonstrate that several Pixar films have achieved consistently strong reception among both critics and audiences,
 rather than excelling on only one review platform. */

--Query 6. Which Pixar films demonstrate the greatest disagreement between critics and audiences?

SELECT
    pf.film AS Film,
    pr.metacritic_score AS MetaMetacriticScore,
    pr.imdb_score * 10 AS IMDbScore100,

    CASE
        WHEN pr.metacritic_score > pr.imdb_score * 10
            THEN pr.metacritic_score - pr.imdb_score * 10
        ELSE pr.imdb_score * 10 - pr.metacritic_score
    END AS RatingDifference,

    CASE
        WHEN pr.metacritic_score > pr.imdb_score * 10
            THEN 'Critics'
        WHEN pr.imdb_score * 10 > pr.metacritic_score
            THEN 'Audiences'
        ELSE 'Equal'
    END AS HigherRatingGroup

FROM dbo.pixar_films AS pf
INNER JOIN dbo.public_response AS pr
    ON pf.film_id = pr.film_id

ORDER BY RatingDifference DESC;

/*The results show that Ratatouille had the greatest disagreement between critics and audiences, with a 15-point difference favoring critics,
followed by Inside Out and Turning Red with 13-point differences. Elemental had the largest difference favoring audiences,at 12 points. Overall,
critics rated 16 of the 28 films higher than audiences, while audiences rated the remaining 12 higher. Cars, The Good Dinosaur, and Lightyear 
demonstrated the strongest agreement, with only a one-point difference.
*/

--Query 7. Do highly rated Pixar films generate higher box office revenue?

WITH FilmRatings AS (
    SELECT
        pf.film AS Film,
        pr.imdb_score AS IMDbScore,
        bo.box_office_worldwide AS WorldwideRevenue,
        CASE
            WHEN pr.imdb_score >= 8.0 THEN 'Highly Rated'
            WHEN pr.imdb_score >= 7.0 THEN 'Moderately Rated'
            ELSE 'Lower Rated'
        END AS RatingCategory
    FROM dbo.pixar_films AS pf
    INNER JOIN dbo.public_response AS pr
        ON pf.film_id = pr.film_id
    INNER JOIN dbo.box_office AS bo
        ON pf.film_id = bo.film_id
)
SELECT
    RatingCategory,
    COUNT(*) AS FilmCount,
    AVG(IMDbScore) AS AverageIMDbScore,
    AVG(WorldwideRevenue) AS AverageRevenue,
    SUM(WorldwideRevenue) AS TotalRevenue,
    MAX(WorldwideRevenue) AS HighestRevenue
FROM FilmRatings
GROUP BY RatingCategory
ORDER BY AverageRevenue DESC;

/*The results show that highly rated Pixar films generated the highest average worldwide revenue at $651.54
million, closely followed by moderately rated films at $644.10 million. Lower-rated films generated significantly less,
averaging $375.60 million. However, moderately rated films produced the highest combined revenue ($8.37 billion) and included 
the highest-grossing individual film ($1.70 billion).These findings suggest a positive association between audience ratings and commercial
 performance, particularly when comparing lower-rated films with the other two categories. However, higher ratings do not necessarily guarantee
greater box office success. */
/*Category III — Creative and production factors

Goal: Identify creative characteristics and production decisions associated with successful films.

Query 8. Which Pixar directors have demonstrated the strongest and most consistent performance?*/

;WITH DirectorFilms AS (
    SELECT DISTINCT
        pp.name AS DirectorName,
        pf.film_id,
        pr.imdb_score AS IMDbScore,
        pr.metacritic_score AS MetacriticScore,
        bo.box_office_worldwide AS WorldwideRevenue

    FROM dbo.pixar_people AS pp
    INNER JOIN dbo.pixar_films AS pf
        ON pp.film_id = pf.film_id
    INNER JOIN dbo.public_response AS pr
        ON pf.film_id = pr.film_id
    INNER JOIN dbo.box_office AS bo
        ON pf.film_id = bo.film_id

    WHERE pp.role_type = 'Director'
)

SELECT
    DirectorName,
    COUNT(*) AS FilmsDirected,
    AVG(IMDbScore) AS AverageIMDbScore,
    AVG(MetacriticScore * 1.0) AS AverageMetacriticScore,
    AVG(WorldwideRevenue) AS AverageWorldwideRevenue,
    ROUND(STDEV(IMDbScore), 2) AS RatingStdDeviation

FROM DirectorFilms
GROUP BY DirectorName
HAVING COUNT(*) >= 2
ORDER BY AverageIMDbScore DESC;

/*The results show that Lee Unkrich demonstrated the strongest overall performance, achieving the highest average IMDb score (8.35),
 the highest average worldwide revenue ($940.81 million), and the lowest rating standard deviation (0.07),
indicating consistent audience reception across his two films. Brad Bird achieved the highest average Metacritic score (88.67), 
while John Lasseter directed the most films (5) but had the greatest variation in audience ratings (0.80).

These findings highlight that directing more films does not necessarily translate into stronger or more consistent performance. 
However, differences in the number of films directed should be considered when comparing directors.*/

--Query 9. Which genres and subgenres are associated with the strongest commercial and critical performance?

;WITH FilmGenres AS (
    SELECT DISTINCT
        pf.film_id,
        g.category AS CategoryType,
        g.value AS GenreName,
        pr.imdb_score AS IMDbScore,
        pr.metacritic_score AS MetacriticScore,
        bo.box_office_worldwide AS WorldwideRevenue

    FROM dbo.genres AS g
    INNER JOIN dbo.pixar_films AS pf
        ON g.film_id = pf.film_id
    INNER JOIN dbo.public_response AS pr
        ON pf.film_id = pr.film_id
    INNER JOIN dbo.box_office AS bo
        ON pf.film_id = bo.film_id
)

SELECT
    CategoryType,
    GenreName,
    COUNT(*) AS FilmCount,
    ROUND(AVG(IMDbScore), 2) AS AverageIMDbScore,
    ROUND(AVG(MetacriticScore * 1.0), 2) AS AverageMetacriticScore,
    AVG(WorldwideRevenue) AS AverageWorldwideRevenue

FROM FilmGenres
GROUP BY CategoryType, GenreName
HAVING COUNT(*) >= 2
ORDER BY AverageWorldwideRevenue DESC;

/*The results show that Teen Comedy generated the highest average worldwide revenue ($859.92 million),
 followed by Urban Adventure ($743.20 million). Supernatural Fantasy achieved the highest average IMDb (8.00) and 
 Metacritic (83.29) scores, while Fairy Tale generated the lowest average revenue ($295.05 million).

These findings suggest that commercially successful subgenres do not necessarily receive the strongest ratings. 
However, differences in sample sizes and overlapping genre classifications should be considered when interpreting the results.*/

--Query 10. Pixar sequels perform better than original films in terms of box office revenue and audience ratings?

;WITH FranchiseGroups AS (
    SELECT
        pf.film AS Film,

        CASE
            WHEN pf.film IN (
                'Toy Story', 'Toy Story 2', 'Toy Story 3',
                'Toy Story 4', 'Lightyear'
            ) THEN 'Toy Story'

            WHEN pf.film IN (
                'Cars', 'Cars 2', 'Cars 3'
            ) THEN 'Cars'

            WHEN pf.film IN (
                'Finding Nemo', 'Finding Dory'
            ) THEN 'Finding Nemo'

            WHEN pf.film IN (
                'The Incredibles', 'Incredibles 2'
            ) THEN 'The Incredibles'

            WHEN pf.film IN (
                'Inside Out', 'Inside Out 2'
            ) THEN 'Inside Out'

            WHEN pf.film IN (
                'Monsters, Inc.', 'Monsters University'
            ) THEN 'Monsters, Inc.'

            ELSE 'Standalone Films'
        END AS Franchise,

        bo.box_office_worldwide AS WorldwideRevenue,
        bo.budget AS ProductionBudget,
        pr.imdb_score AS IMDbScore

    FROM dbo.pixar_films AS pf

    INNER JOIN dbo.box_office AS bo
        ON pf.film_id = bo.film_id

    INNER JOIN dbo.public_response AS pr
        ON pf.film_id = pr.film_id
)

SELECT
    Franchise,
    COUNT(*) AS FilmCount,
    ROUND(AVG(WorldwideRevenue), 0) AS AverageWorldwideRevenue,
    ROUND(AVG(WorldwideRevenue * 1.0 /
        NULLIF(ProductionBudget, 0)), 2)
        AS AverageRevenueBudgetRatio,
    ROUND(AVG(IMDbScore), 2) AS AverageIMDbScore

FROM FranchiseGroups

GROUP BY Franchise

ORDER BY AverageWorldwideRevenue DESC;


/*The results show that the Inside Out franchise achieved the highest average worldwide revenue ($1.28 billion) and IMDb score (7.85),
 while the Finding Nemo franchise demonstrated the strongest revenue-to-budget ratio (7.20). Standalone films generated the lowest average 
 worldwide revenue ($396.87 million). These findings suggest that established franchises generally demonstrate stronger commercial performance,
  although financial success varies across franchises. */

/*Category IV — Industry recognition and overall success

Goal: Evaluate Academy Award recognition and identify films that demonstrate success across multiple dimensions.

-- Query 11. Which Pixar films achieved the greatest Academy Award recognition?*/

SELECT
    pf.film AS Film,

    COUNT(CASE
        WHEN a.status IN ('Won', 'Nominated')
        THEN 1
    END) AS TotalNominations,

    COUNT(CASE
        WHEN a.status = 'Won'
        THEN 1
    END) AS AwardsWon,

    COUNT(CASE
        WHEN a.status = 'Nominated'
        THEN 1
    END) AS NominationsNotWon,

    ROUND(
        COUNT(CASE WHEN a.status = 'Won'
            THEN 1 END) * 100.0 /
        NULLIF(COUNT(CASE
            WHEN a.status IN ('Won', 'Nominated')
            THEN 1 END), 0), 2
    ) AS AwardWinRate

FROM dbo.pixar_films AS pf
LEFT JOIN dbo.academy AS a
    ON pf.film_id = a.film_id

GROUP BY pf.film
ORDER BY AwardsWon DESC, TotalNominations DESC;

/*The results show that five Pixar films tied for the most Academy Award wins, with two awards each.
 **Coco and Brave achieved the highest win rate (100%)**, winning every award for which they were nominated.
 WALL-E received the most nominations (6) but won only one award, resulting in a 16.67% win rate.

These findings demonstrate that receiving more nominations does not necessarily translate into more wins. Additionally, 
six films received no nominations.*/

--Query 12. Which Pixar films demonstrate the strongest overall performance across revenue, ratings, and Academy Awards?

;WITH FilmPerformance AS (
    SELECT
        pf.film AS Film,
        bo.box_office_worldwide AS WorldwideRevenue,
        pr.imdb_score AS IMDbScore,

        COUNT(CASE
            WHEN a.status = 'Won'
            THEN 1
        END) AS AwardsWon

    FROM dbo.pixar_films AS pf
    INNER JOIN dbo.box_office AS bo
        ON pf.film_id = bo.film_id
    INNER JOIN dbo.public_response AS pr
        ON pf.film_id = pr.film_id
    LEFT JOIN dbo.academy AS a
        ON pf.film_id = a.film_id

    GROUP BY
        pf.film,
        bo.box_office_worldwide,
        pr.imdb_score
),

FilmRankings AS (
    SELECT
        Film,
        WorldwideRevenue,
        IMDbScore,
        AwardsWon,

        DENSE_RANK() OVER (ORDER BY WorldwideRevenue DESC)
            AS RevenueRank,

        DENSE_RANK() OVER (ORDER BY IMDbScore DESC)
            AS AudienceRank,

        DENSE_RANK() OVER (ORDER BY AwardsWon DESC)
            AS AwardsRank

    FROM FilmPerformance
)

SELECT
    *,
    RevenueRank + AudienceRank + AwardsRank
        AS CombinedRankScore,

    DENSE_RANK() OVER (
        ORDER BY RevenueRank + AudienceRank + AwardsRank
    ) AS OverallRank

FROM FilmRankings
ORDER BY OverallRank;

/*The results show that Toy Story 3 achieved the strongest overall performance, ranking first with a combined score of 7, 
followed by Coco with a score of 10. Finding Nemo and Inside Out 2 tied for third place, despite having different strengths 
in audience reception, revenue, and Academy Award recognition. Turning Red ranked last with a combined score of 43.

These findings demonstrate that the highest-grossing film does not necessarily achieve the strongest overall performance.
 Under our proposed ranking methodology, films that perform well across multiple dimensions achieve higher overall rankings.