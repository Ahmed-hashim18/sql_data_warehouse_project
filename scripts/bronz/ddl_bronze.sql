/*
===============================================================================
Script Name:    ddl_bronze.sql
Layer:          Bronze (Raw Ingestion)
Project:        SQL Data Warehouse Project (Medallion Architecture)
Author:         Ahmed Hashim
Purpose:        Creates DDL definitions for raw CRM and ERP source tables in
                the 'bronze' schema. Existing tables are dropped and recreated
                to support clean, repeatable schema initialization.

Sources:
  - CRM CSVs: cust_info, prd_info, sales_details
  - ERP CSVs: CUST_AZ12, LOC_A101, PX_CAT_G1V2

Notes:
  - Intentionally omits GO batch separators for DBeaver compatibility.
  - Approximate source row counts are noted for reference only.
===============================================================================
*/

-- ============================================================================
-- CRM Source Tables (CSV Ingestion)
-- ============================================================================

-- Table: bronze.crm_cust_info
-- Source: CRM customer CSV (~18,532 rows)
-- Columns: cst_id, cst_key, cst_firstname, cst_lastname,
--          cst_marital_status, cst_gndr, cst_create_date
IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;
CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);

-- Table: bronze.crm_prd_info
-- Source: CRM product CSV (~398 rows)
-- Columns: prd_id, prd_key, prd_nm, prd_cost, prd_line, prd_start_dt, prd_end_dt
IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info (
    prd_id          INT,
    prd_key         NVARCHAR(50),
    prd_nm          NVARCHAR(50),
    prd_cost        INT,
    prd_line        NVARCHAR(50),
    prd_start_dt    DATETIME,
    prd_end_dt      DATETIME
);

-- Table: bronze.crm_sales_details
-- Source: CRM sales details CSV (~60,399 rows)
-- Columns: sls_ord_num, sls_prd_key, sls_cust_id, sls_order_dt, sls_ship_dt,
--          sls_due_dt, sls_sales, sls_quantity, sls_price
IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details (
    sls_ord_num     NVARCHAR(50),
    sls_prd_key     NVARCHAR(50),
    sls_cust_id     INT,
    sls_order_dt    INT,
    sls_ship_dt     INT,
    sls_due_dt      INT,
    sls_sales       INT,
    sls_quantity    INT,
    sls_price       INT
);

-- ============================================================================
-- ERP Source Tables (CSV Ingestion)
-- ============================================================================

-- Table: bronze.erp_cust_az12
-- Source: ERP customer CSV (cid, bdate, gen)
IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;
CREATE TABLE bronze.erp_cust_az12 (
    cid     NVARCHAR(50),
    bdate   DATE,
    gen     NVARCHAR(50)
);

-- Table: bronze.erp_loc_a101
-- Source: ERP location CSV (cid, cntry)
IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;
CREATE TABLE bronze.erp_loc_a101 (
    cid     NVARCHAR(50),
    cntry   NVARCHAR(50)
);

-- Table: bronze.erp_px_cat_g1v2
-- Source: ERP product category CSV (id, cat, subcat, maintenance)
IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;
CREATE TABLE bronze.erp_px_cat_g1v2 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);
