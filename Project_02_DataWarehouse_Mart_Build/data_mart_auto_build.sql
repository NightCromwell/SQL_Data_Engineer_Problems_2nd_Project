-- This script puporse is to run automatically the datamart evety time neeeded
-- for better result use at LB_SQL_Data_Engineer_Projects

-- WARINIGN use with responsibilitie, because it can cause an infinite loop 
-- to use this script use : .read Project_02_DataWarehouse_Mart_Build\data_mart_auto_build.sql
-- and from terminal use: duckdb project2_dw_marts -c ".read Project_02_DataWarehouse_Mart_Build/data_mart_auto_build.sql"

-- STEP1: create the schemas that we will use
.read Project_02_DataWarehouse_Mart_Build/01_DDL_init__dw_database_p2.sql

-- STEP2: create the bronze tables
.read Project_02_DataWarehouse_Mart_Build/bronze_l/02_DDL_bronze_create_tables_dw.sql

-- STEP3: insert data into the bronze tables
.read Project_02_DataWarehouse_Mart_Build/bronze_l/03_DDL_insert_data_dw.sql

-- STEP4: create the gold tables
.read Project_02_DataWarehouse_Mart_Build/gold_layer/04_DDL_create_gold_tables.sql

-- STEP5: insert data into the gold layer
.read  Project_02_DataWarehouse_Mart_Build/gold_layer/05_DDL_gold_insert_usable_data.sql

-- STEP6: here is the auto creating of the flat_mart of job_postings
.read Project_02_DataWarehouse_Mart_Build/06_DDL_Create_flat_mart.sql

--STEP7: for the skill mart that we use
.read Project_02_DataWarehouse_Mart_Build/07_DDL_create_skills_mart.sql

--STEP8: init priority mart snapshot
.read Project_02_DataWarehouse_Mart_Build/08_DDL_create_priority_mart.sql

--STEP9: merging and updating priority mart snapshot
.read Project_02_DataWarehouse_Mart_Build/09_DDL_update_priority_mart.sql

--STEP10: creating the company mart
.read Project_02_DataWarehouse_Mart_Build/10_DDL_company_mart.sql