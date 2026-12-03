USE SupplyChainDB;
GO   

CREATE OR ALTER PROCEDURE gold.load_tables
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @start_time DATETIME2 = SYSDATETIME();
    DECLARE @end_time   DATETIME2;
    ---
    DECLARE @start_load_time DATETIME2 = SYSDATETIME();  
    DECLARE @end_load_time   DATETIME2;

    BEGIN TRY
        BEGIN TRANSACTION;

        PRINT '>> Clearing tables';
        TRUNCATE TABLE gold.fact_order_items;
        DELETE FROM gold.dim_customer;
        DELETE FROM gold.dim_product;
        DELETE FROM gold.dim_shipping;
        DELETE FROM gold.dim_geography;

        -- LOAD: dimensions first
        PRINT '>> Loading gold.dim_customer';
        SET @start_time = SYSDATETIME();
        BULK INSERT gold.dim_customer
        FROM 'C:\Users\COLLINS\Documents\data-projects\daco-supply-chain-projects\Processed-data\dim_customer.csv'
        WITH (
            FORMAT     = 'CSV',
            FIELDQUOTE = '"',
            FIRSTROW   = 2,
            CODEPAGE   = '65001',
            TABLOCK
        );
        SET @end_time = SYSDATETIME();
        PRINT 'Done in ' + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS VARCHAR(20)) + ' ms';

        PRINT '>> Loading gold.dim_product';
        SET @start_time = SYSDATETIME();
        BULK INSERT gold.dim_product
        FROM 'C:\Users\COLLINS\Documents\data-projects\daco-supply-chain-projects\Processed-data\dim_product.csv'
        WITH (
            FORMAT     = 'CSV',
            FIELDQUOTE = '"',
            FIRSTROW   = 2,
            CODEPAGE   = '65001',
            TABLOCK
        );
        SET @end_time = SYSDATETIME();
        PRINT 'Done in ' + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS VARCHAR(20)) + ' ms';

        PRINT '>> Loading gold.dim_shipping';
        SET @start_time = SYSDATETIME();
        BULK INSERT gold.dim_shipping
        FROM 'C:\Users\COLLINS\Documents\data-projects\daco-supply-chain-projects\Processed-data\dim_shipping.csv'
        WITH (
            FORMAT     = 'CSV',
            FIELDQUOTE = '"',
            FIRSTROW   = 2,
            CODEPAGE   = '65001',
            TABLOCK
        );
        SET @end_time = SYSDATETIME();   
        PRINT 'Done in ' + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS VARCHAR(20)) + ' ms';

        PRINT '>> Loading gold.dim_geography';
        SET @start_time = SYSDATETIME();
        BULK INSERT gold.dim_geography
        FROM 'C:\Users\COLLINS\Documents\data-projects\daco-supply-chain-projects\Processed-data\dim_geography.csv'
        WITH (
            FORMAT     = 'CSV',
            FIELDQUOTE = '"',
            FIRSTROW   = 2,
            CODEPAGE   = '65001',
            TABLOCK
        );
        SET @end_time = SYSDATETIME();
        PRINT 'Done in ' + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS VARCHAR(20)) + ' ms';

        
        PRINT '>> Loading gold.fact_order_items';   
        SET @start_time = SYSDATETIME();
        BULK INSERT gold.fact_order_items
        FROM 'C:\Users\COLLINS\Documents\data-projects\daco-supply-chain-projects\Processed-data\fact_order_items.csv'
        WITH (
            FORMAT            = 'CSV',
            FIELDQUOTE        = '"',
            FIRSTROW          = 2,
            CODEPAGE          = '65001',
            TABLOCK,
            CHECK_CONSTRAINTS
        );
        SET @end_time = SYSDATETIME();
        PRINT 'Done in ' + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS VARCHAR(20)) + ' ms';

        COMMIT TRANSACTION;
        SET @end_load_time = SYSDATETIME();
        PRINT '>> All tables loaded in ' + CAST(DATEDIFF(SECOND, @start_load_time, @end_load_time) AS VARCHAR(20)) + ' s';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        PRINT '==== ERROR DURING LOAD ====';
        PRINT 'Message: ' + ERROR_MESSAGE();
        PRINT 'Number : ' + CAST(ERROR_NUMBER() AS VARCHAR(10));
        PRINT 'State  : ' + CAST(ERROR_STATE()  AS VARCHAR(10));
        PRINT 'Line   : ' + CAST(ERROR_LINE()   AS VARCHAR(10));

        THROW;
    END CATCH
END;
GO

EXEC gold.load_tables;