/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    Loads raw CSV datasets from CRM and ERP sources into the 'bronze' schema
    using a Full Load pattern (TRUNCATE + BULK INSERT). Tracks per-table load
    durations and total batch duration, with TRY/CATCH error handling.

Platform / Environment Notes:
    - File paths target the Docker container filesystem on macOS/Linux:
      /var/opt/mssql/datasets/...
    - ROWTERMINATOR = '0x0a' (LF / Unix line endings) is used for macOS/Linux
      Docker containers.
    - If running SQL Server natively on Windows (or using Windows-formatted CSVs
      with CRLF line endings), change ROWTERMINATOR to '\r\n' (or '0x0d0a')
      and update the FROM file paths accordingly.
    - ERP filenames are case-sensitive inside Linux containers.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    -- Variables for per-table and total batch duration tracking
    DECLARE
        @start_time      DATETIME,
        @end_time        DATETIME,
        @start_load_time DATETIME,
        @end_load_time   DATETIME;

    BEGIN TRY
        SET @start_load_time = GETDATE();

        PRINT '=====================================';
        PRINT 'Loading Bronze Layer';
        PRINT '=====================================';

        -- ---------------------------------------------------------------------
        -- CRM Tables (Full Load: Truncate & Bulk Insert)
        -- ---------------------------------------------------------------------
        PRINT '-------------------------------------';
        PRINT 'Loading CRM Tables data';
        PRINT '-------------------------------------';

        -- 1. bronze.crm_cust_info
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_cust_info';
        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> Inserting Data Into: bronze.crm_cust_info';
        BULK INSERT bronze.crm_cust_info
        FROM '/var/opt/mssql/datasets/source_crm/cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- 2. bronze.crm_prd_info
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> Inserting Data Into: bronze.crm_prd_info';
        BULK INSERT bronze.crm_prd_info
        FROM '/var/opt/mssql/datasets/source_crm/prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- 3. bronze.crm_sales_details
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting Data Into: bronze.crm_sales_details';
        BULK INSERT bronze.crm_sales_details
        FROM '/var/opt/mssql/datasets/source_crm/sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- ---------------------------------------------------------------------
        -- ERP Tables (Full Load: Truncate & Bulk Insert)
        -- ---------------------------------------------------------------------
        PRINT '-------------------------------------';
        PRINT 'Loading ERP Tables data';
        PRINT '-------------------------------------';

        -- 4. bronze.erp_cust_az12
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';
        BULK INSERT bronze.erp_cust_az12
        FROM '/var/opt/mssql/datasets/source_erp/CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- 5. bronze.erp_loc_a101
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_loc_a101';
        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';
        BULK INSERT bronze.erp_loc_a101
        FROM '/var/opt/mssql/datasets/source_erp/LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- 6. bronze.erp_px_cat_g1v2
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM '/var/opt/mssql/datasets/source_erp/PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a', -- LF (macOS/Linux/Docker); Windows CRLF: '\r\n'
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '-------------------------------------';

        -- Total Bronze Layer load duration
        SET @end_load_time = GETDATE();
        PRINT '=====================================';
        PRINT 'Loading Bronze Layer Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @start_load_time, @end_load_time) AS NVARCHAR(20)) + ' seconds';
        PRINT '=====================================';
    END TRY
    BEGIN CATCH
        PRINT '=====================================';
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number : ' + CAST(ERROR_NUMBER() AS NVARCHAR(20));
        PRINT 'Error State  : ' + CAST(ERROR_STATE() AS NVARCHAR(20));
        PRINT '=====================================';
    END CATCH
END;



