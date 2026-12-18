/*
===============================================================================
Script Name:    init_database.sql
Project:        SQL Data Warehouse Project (Medallion Architecture)
Author:         Ahmed Hashim


Purpose:        Creates the 'DataWarehouse' database and initializes the three
                Medallion Architecture schemas ('bronze', 'silver', 'gold'),
                then verifies the active database and created schemas.
===============================================================================
*/

-- Create our Database
CREATE DATABASE DataWarehouse;

--use our new database
USE DataWarehouse;

-- Create 3 Schema for each layer of our Archutcture
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;



-- Check our Database and our created schemasa
SELECT DB_NAME() AS current_database;

SELECT name
FROM sys.schemas
WHERE name IN ('bronze', 'silver', 'gold', 'dbo')
ORDER BY name;
