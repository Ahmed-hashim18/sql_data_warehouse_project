/*
===============================================================================
Quality Checks: Bronze Layer (Read-Only Validation)
===============================================================================
Script Purpose:
    Performs lightweight completeness, schema, and key sanity checks on the
    'bronze' schema after running EXEC bronze.load_bronze.
    Does NOT modify or clean data (raw ingestion stays untouched).
===============================================================================
*/

-- 1. Row counts (Completeness check)
SELECT 'crm_cust_info' table_name, COUNT(*) row_count FROM bronze.crm_cust_info
UNION ALL SELECT 'crm_prd_info',      COUNT(*) FROM bronze.crm_prd_info
UNION ALL SELECT 'crm_sales_details', COUNT(*) FROM bronze.crm_sales_details
UNION ALL SELECT 'erp_cust_az12',     COUNT(*) FROM bronze.erp_cust_az12
UNION ALL SELECT 'erp_loc_a101',      COUNT(*) FROM bronze.erp_loc_a101
UNION ALL SELECT 'erp_px_cat_g1v2',   COUNT(*) FROM bronze.erp_px_cat_g1v2;

-- 2. Schema & column check
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
ORDER BY TABLE_NAME;

-- 3. Primary Key NULLs & duplicates (CRM)
SELECT cst_id, COUNT(*) cnt
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING cst_id IS NULL OR COUNT(*) > 1;

SELECT prd_id, COUNT(*) AS cnt
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING prd_id IS NULL OR COUNT(*) > 1;

-- 4. Quick sample preview
SELECT TOP 10 * FROM bronze.crm_cust_info;
SELECT TOP 10 * FROM bronze.crm_prd_info;
SELECT TOP 10 * FROM bronze.crm_sales_details;
