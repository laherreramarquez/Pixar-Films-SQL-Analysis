# Cleaned Pixar Dataset

This folder contains the transformed CSV files prepared
for implementation in Azure SQL Database.

## Data Preparation

The original datasets were transformed using Microsoft
Power Query and Power BI.

Transformations included:

- Standardization of film identifiers.
- Creation of primary and foreign key columns.
- Removal of redundant film title columns.
- Review and standardization of data types.
- Validation of relationship cardinalities.

## Dataset Overview

| Table | Expected Records |
|---|---:|
| pixar_films | 28 |
| box_office | 28 |
| public_response | 28 |
| academy | 89 |
| genres | 204 |
| pixar_people | 260 |
| **Total** | **637** |

## Export Method

The transformed tables were copied from Power BI
into Microsoft Excel and saved as individual
UTF-8 CSV files.

The original datasets remain unchanged in the
parent data folder.

## Destination

The cleaned datasets will be imported into Azure SQL
Database for relational database implementation
and T-SQL analysis.
