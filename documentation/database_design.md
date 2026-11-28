# Pixar Films — Database Design

## 1. Database Overview

**Database Name:** PixarFilmsDB

**Database Platform:** Microsoft Azure SQL Database

**Data Source:** [Maven Analytics — Pixar Films](https://mavenanalytics.io/data-playground/pixar-films)

The proposed relational database consists of six interconnected tables containing information about Pixar films, financial performance, public reception, Academy Awards, genres, and creative personnel.

## 2. Design Objectives

- Maintain data integrity and consistency.
- Establish appropriate primary and foreign keys.
- Assign appropriate SQL data types.
- Reduce redundant information.
- Support efficient relational queries and data analysis.
- Preserve the original dataset in a separate directory.

## 3. Database Schema

### pixar_films

| Column | Data Type | Constraint |
|---|---|---|
| film_id | INT | Primary Key |
| film | NVARCHAR(100) | NOT NULL, UNIQUE |
| release_date | DATE | NOT NULL |
| run_time | INT | NOT NULL |
| film_rating | VARCHAR(10) | NOT NULL |
| plot | NVARCHAR(1000) | NOT NULL |

### box_office

| Column | Data Type | Constraint |
|---|---|---|
| film_id | INT | Primary Key, Foreign Key |
| budget | DECIMAL(18,2) | NULL |
| box_office_us_canada | DECIMAL(18,2) | NOT NULL |
| box_office_other | DECIMAL(18,2) | NOT NULL |
| box_office_worldwide | DECIMAL(18,2) | NOT NULL |

### public_response

| Column | Data Type | Constraint |
|---|---|---|
| film_id | INT | Primary Key, Foreign Key |
| rotten_tomatoes_score | INT | NOT NULL |
| rotten_tomatoes_counts | INT | NOT NULL |
| metacritic_score | INT | NOT NULL |
| metacritic_counts | INT | NOT NULL |
| cinema_score | VARCHAR(5) | NULL |
| imdb_score | DECIMAL(3,1) | NOT NULL |
| imdb_counts | INT | NOT NULL |

### academy

| Column | Data Type | Constraint |
|---|---|---|
| academy_id | INT | Primary Key, IDENTITY |
| film_id | INT | Foreign Key, NOT NULL |
| award_type | NVARCHAR(100) | NOT NULL |
| status | NVARCHAR(50) | NOT NULL |

### genres

| Column | Data Type | Constraint |
|---|---|---|
| genre_id | INT | Primary Key, IDENTITY |
| film_id | INT | Foreign Key, NOT NULL |
| category | VARCHAR(20) | NOT NULL |
| value | NVARCHAR(100) | NOT NULL |

### pixar_people

| Column | Data Type | Constraint |
|---|---|---|
| personnel_id | INT | Primary Key, IDENTITY |
| film_id | INT | Foreign Key, NOT NULL |
| role_type | NVARCHAR(50) | NOT NULL |
| name | NVARCHAR(100) | NOT NULL |

## 4. Database Relationships

The pixar_films table will serve as the central table. All remaining tables will reference its primary key through the film_id column.

| Parent Table | Related Table | Cardinality |
|---|---|---|
| pixar_films | box_office | One-to-One |
| pixar_films | public_response | One-to-One |
| pixar_films | academy | One-to-Many |
| pixar_films | genres | One-to-Many |
| pixar_films | pixar_people | One-to-Many |

## 5. Entity Relationship Diagram

The ERD will be added after the proposed database design has been reviewed.

## 6. Proposed Data Transformation Plan

- Rename the original number column to film_id in the pixar_films table.
- Map film titles to their corresponding film_id values in the remaining tables.
- Replace redundant film title columns in related tables with film_id.
- Introduce unique identifiers for academy, genres, and pixar_people.
- Preserve missing budget and CinemaScore values as NULL.
- Review and remove seven exact duplicate personnel records.
- Validate referential integrity after importing the tables.

## 7. Expected Database Size

| Table | Original Records | Expected Cleaned Records |
|---|---:|---:|
| pixar_films | 28 | 28 |
| box_office | 28 | 28 |
| public_response | 28 | 28 |
| academy | 89 | 89 |
| genres | 204 | 204 |
| pixar_people | 260 | 253 |
| **Total** | **637** | **630** |

The project will retain the original six data tables without adding supplementary records. The resulting database is below the approximate row-count requirement specified in the project instructions.

## 8. Database Implementation Status

- [x] Preliminary dataset inspection
- [x] Proposed table structures
- [x] Proposed primary and foreign keys
- [x] Proposed SQL data types
- [x] Team review of database design
- [x] Final ERD
- [x] Data transformation
- [ ] Azure SQL Database creation
- [ ] Table creation and data import
- [ ] Database validation
      
## Entity Relationship Diagram (ERD)

The relational database model was developed and validated using Microsoft Power BI. The model consists of six tables connected through five active relationships using film_id.

![Pixar Database ERD](Pixar_Database_ERD.png)

### Relationship Validation

- Two one-to-one relationships.
- Three one-to-many relationships.
- All five relationships are active.
- All relationships connect through film_id.
- Pixar_films serves as the central parent table.

The model will serve as the blueprint for implementing the relational database in Azure SQL.
