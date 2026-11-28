-- Pixar Films SQL Analysis
-- Database: PixarFilmsDB
-- Purpose: Validate database implementation and referential integrity.
-- Run while connected to PixarFilmsDB in Azure SQL Database.
-- This script is read-only and does not modify any records.

-- 1. Validate record counts
-- Expected: 28, 28, 28, 89, 204, 260 (637 records total).
SELECT 'pixar_films' AS TableName, COUNT(*) AS RecordCount
FROM dbo.pixar_films
UNION ALL
SELECT 'box_office', COUNT(*) FROM dbo.box_office
UNION ALL
SELECT 'public_response', COUNT(*) FROM dbo.public_response
UNION ALL
SELECT 'academy', COUNT(*) FROM dbo.academy
UNION ALL
SELECT 'genres', COUNT(*) FROM dbo.genres
UNION ALL
SELECT 'pixar_people', COUNT(*) FROM dbo.pixar_people;

-- 2. Validate primary and foreign key constraints
-- Expected: six primary keys and five foreign keys.
SELECT
    TABLE_NAME AS TableName,
    CONSTRAINT_NAME AS ConstraintName,
    CONSTRAINT_TYPE AS ConstraintType
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE CONSTRAINT_TYPE IN ('PRIMARY KEY', 'FOREIGN KEY')
    AND TABLE_SCHEMA = 'dbo'
    AND TABLE_NAME IN ('pixar_films', 'box_office', 'public_response',
                       'academy', 'genres', 'pixar_people')
ORDER BY CONSTRAINT_TYPE, TABLE_NAME;

-- 3. Validate foreign key relationships and enforcement
-- Expected: five relationships referencing pixar_films(film_id).
-- IsDisabled = 0 (False): the constraint is enabled.
-- IsNotTrusted = 0 (False): existing data has been validated.
SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    COL_NAME(fkc.parent_object_id,
             fkc.parent_column_id) AS ForeignKeyColumn,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable,
    COL_NAME(fkc.referenced_object_id,
             fkc.referenced_column_id) AS ReferencedColumn,
    fk.is_disabled AS IsDisabled,
    fk.is_not_trusted AS IsNotTrusted
FROM sys.foreign_keys AS fk
INNER JOIN sys.foreign_key_columns AS fkc
    ON fk.object_id = fkc.constraint_object_id
WHERE fk.referenced_object_id = OBJECT_ID('dbo.pixar_films')
ORDER BY ChildTable, ForeignKeyColumn;
