
/*
================================================================================
Project       : Supply Chain Data Analytics
Database      : SupplyChainDB
Schema        : gold
Description   : Drops and recreates the SupplyChainDB database, then initializes
                the Gold schema.
DBMS          : Microsoft SQL Server

WARNING:
Executing this script will permanently delete the existing SupplyChainDB
database, including all tables, records, views, stored procedures, and other
database objects.

Ensure that any important data has been backed up before execution.
================================================================================
*/


/*
--------------------------------------------------------------------------------
1. DROP EXISTING DATABASE
--------------------------------------------------------------------------------
*/

USE master;
GO

-- Check whether the database exists before attempting to drop it.
IF DB_ID('SupplyChainDB') IS NOT NULL
BEGIN
    PRINT 'WARNING: SupplyChainDB exists and will be permanently deleted.';

    -- Terminate existing connections to allow the database to be dropped.
    ALTER DATABASE SupplyChainDB
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    -- Permanently delete the existing database.
    DROP DATABASE SupplyChainDB;

    PRINT 'Existing SupplyChainDB database dropped successfully.';
END
ELSE
BEGIN
    PRINT 'SupplyChainDB does not exist. Proceeding with creation.';
END;
GO


/*
--------------------------------------------------------------------------------
2. CREATE DATABASE
--------------------------------------------------------------------------------
*/

CREATE DATABASE SupplyChainDB;

PRINT 'SupplyChainDB database created successfully.';
GO


/*
--------------------------------------------------------------------------------
3. SELECT TARGET DATABASE
--------------------------------------------------------------------------------
*/

USE SupplyChainDB;
GO


/*
--------------------------------------------------------------------------------
4. CREATE GOLD SCHEMA
--------------------------------------------------------------------------------
*/

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'gold'
)
BEGIN
    EXEC('CREATE SCHEMA gold');
    PRINT 'Gold schema created successfully.';
END
ELSE
BEGIN
    PRINT 'Gold schema already exists.';
END;
GO



