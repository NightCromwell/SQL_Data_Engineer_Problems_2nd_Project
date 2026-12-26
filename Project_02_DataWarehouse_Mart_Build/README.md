# Data Warehouse & Mart Build: Production ETL Pipeline

A Data Engineering pipeline that uses **csv files from google cloud storage** into a **Data Warehouse with two layers and a normalized star schema** and then is used to some **analytical Data Marts.** 

![Project2_Diagram](../Resources/diagram_project2.svg)


## Executive Summary

- **Pipeline Scope:** Built a complete **ETL pipeline** from csv files into a Data Warehouse with a **bronze layer** of raw data and a **gold layer with clean, standarized data with a star schema** that goes into different **Data Marts for analytics**

- **Data Modeling:** We boult a fact table, multiple dimention tables and bridge tables with many to many relationships.

- **ETL Development:** Implemented a raw **extract, transform, load** and then **a cleansing, standaritation** for **data quality** checks.

- **Mart Architecture:** Created **4 specialized Data Marts (flat, skills, priority, company)** with additive measures and incremental update patterns.

## Problem & Context

Transform **Raw CSV files** from data jobs in Google Cloud Storage with no structure into standarized data for analytics to answer:

- Which skills are the most in-demanded over time?.

- What are the hiring trends by company and location?.

- How do Salary patterns vary by role and skill?.

**CHALLENGE:** Analytical teams need a single source of truth system **A Data Warehouse** to enable consistent, reliable analysis. Additionally, specialized **Data Marts** are needed to optimize resources by pre-aggregating data for specific cases to reduce query complexity and improving performance for common analytical patterns. 

**SOLUTION:** end-to-end ETL Pipeline that extracts CSV files from a cloud storage, insert the raw data into the bronze layer then **realize cleansing, standaritation & normalitation** into a **star schema gold layer** with fact and dimentions and creates specialized data marts optimazed for specific use cases for the analytical teams.

## Tech Stack

- **Database:** DuckDB (file-based OLAP database)

- **Language** SQL (DDL for schema desing, DML for data loading and transformation)

- **Data Model:** Star Schema (fact table with dimention tables united by bridge tables)

- **Development:** VSCode (for SQL editing), Terminal (for DuckDB CLI execution), Drawio (for architecture desisning of the datawarehouse)

- **Automatization:** Using SQL script for pipeline orchesttatio in the next script [data_mart_auto_build.sql](/Project_02_DataWarehouse_Mart_Build/data_mart_auto_build.sql)

- **Version Control:** Git & Github (for versioned pipeline scripts)

## Pipeline Architecture

![Project2_Diagram](../Resources/diagram_project2.svg)

Pipeline that takes CSVs from the sources then into a bronze layer, then into a normalized star schema gold layer, then builds specilized data marts for the analytical teams.

### Data Warehouse

Data Warehouse that recieves raw csv in a bronze layer, then transform it, cleans it for data marts in a gold layer

![Data_warehouse](../Resources/Data_Warehouse.png)

#### DW Bronze Layer

Denormilized bronze layer tables `bronze.company_info`, `bronze.skills1_info`, `bronze.postof_jobs`, `bronze.skills_job_dim`

- **SQL Files:**
    - [01__DDL_init_dw_database_p2.sql](/Project_02_DataWarehouse_Mart_Build/01_DDL_init__dw_database_p2.sql) -  Creates the bronze and gold layer
    - [02__DDL_bronze_create_tables_dw.sql](/Project_02_DataWarehouse_Mart_Build/bronze_l/02_DDL_bronze_create_tables_dw.sql) -  Creates the bronze layer tables
    - [03__DDL_insert_data_dw.sql](/Project_02_DataWarehouse_Mart_Build/bronze_l/03_DDL_insert_data_dw.sql) -  Inserts the raw data into bronze layer tables

#### DW Gold Layer

Normalized Gold layer tables in a star schema with `gold.company_dim`, `gold.skills_dim`, `gold.skills_job_bridge`, `gold.job_postings_fact`

- **SQL Files:**
    - [04__DDL_create_gold_tables.sql](/Project_02_DataWarehouse_Mart_Build/gold_layer/04_DDL_create_gold_tables.sql) -  Creates the gold layer tables
    - [05__DDL_gold_insert_usable_data.sql](/Project_02_DataWarehouse_Mart_Build/gold_layer/05_DDL_gold_insert_usable_data.sql) - After clean and standarized the data insert the data into gold layer tables

### Flat Mart

Denoramilized table with all dimentions for ad-hoc queries

![flat_mart](/Resources/Flat_Mart.png)

- **SQL Files:**
    - [06__DDL_create_flat_mart.sql](/Project_02_DataWarehouse_Mart_Build/06_DDL_Create_flat_mart.sql) - Build denormalized table with all dimentions joined to it.

### Skills Mart

Time-series skill demand analysis with additive measures.

![skills_mart](/Resources/Skills_Mart.png)

- **SQL Files:**
    - [07_DDL_create_skills_mart.sql](/Project_02_DataWarehouse_Mart_Build/07_DDL_create_skills_mart.sql) - Build time-series skill demand mart.

### Priority Mart

Priority role tracking with incremental update using MERGE operations.

![priority_mart](/Resources/Priority_Mart.png)

- **SQL Files:**
    - [08_DDL_create_priority_mart.sql](/Project_02_DataWarehouse_Mart_Build/08_DDL_create_priority_mart.sql) - Build of priority roles and jobs snapshot.
    - [09_DDL_update_priority_mart.sql](/Project_02_DataWarehouse_Mart_Build/09_DDL_update_priority_mart.sql) - Incremental update using merge

### Company Mart

Company hiring trends by role, location and month.

![company_mart](/Resources/Company_Mart.png)

- **SQL Files:**
    - [10_DDL_company_mart.sql](/Project_02_DataWarehouse_Mart_Build/10_DDL_company_mart.sql) - Build company hiring trends mart.

## Data Engineering Skills Demostrated

### ETL Pipeline Development

- **Extract:** Direct CSV loading from Google Cloud Storage using DuckDB `httpfs` extension.
- **Transform:** Data normalization, cleansing, type conversion and quality filtering.
- **Load:** Idempotent table creation with `DROP SCHEMA IF EXIST CASCADE`, `CREATE OR REPLACE TABLE` and `TRUNCATE TABLE` patterns.
- **Incremental Updates:** MERGE operations for upsert patterns (`INSERT`, `UPDATE`, `DELETE`) in single statement.
- **Orchestation:** Master SQL script (`data_mart_auto_build.sql`) for automated pipeline execution.
 
### Data Modeling (Dimentional)

- **Star Schema Desing:** In gold layer having (`gold.job_postings_fact`) with dimentional tables (`gold.skills_dim`, `gold.company.dim`).

- **Bridge tables:** Having MANY-to-MANY relationship handling (`skills_job_bridge`, `bridge.company_location`).

- **Grain Definition:** Proper fact table granularity (skill + month, company + title + location + month).

- **Additive Measures:** Counts and sums that can be safely re-aggregated.

- **Surrogate Keys:** Sequencial ID generation using CTEs with JOIN

### SQL Advanced Techniques

- **DDL Operations:** `CREATE TABLE`, `DROP SCHEMA`, `TRUNCATE TABLE`.
- **DML Operations:** `INSERT INTO SELECT` for the CSV.
- **MERGE Operations:** incremental updates using `MERGE INTO` with `WHEN MATCHED`, `WHEN NOT MATCHED`, `WHEN NOT MATCHED BY SOURCE`.
- **CTE:** Common Table Expretions for complex transformations, flags and boolean creation.
- **Date Funtions:** `DATE TRUNC()`, `YEAR()`, `MONTH()`, `QUARTER()` for temporal dimention creations.
- **String Funtions:** `CONCAT()` for concatenation, `REPLACE()` for cleansing.
- **Boolean Logic:** `CASE WHEN` for flags and convertions. 

### Data Quality &  Production Practices

- **Idempotency:** Scripts safely rerunnable without problem.
- **Data Validation:** Verification Queries at each pipeline step to ensure data integrity.
- **Type Safety:** Proper data type definitions (`NVARCHAR`, `INT`, `DOUBLE`, `BOOLEAN`, `TIMESTAMP`).
- **Schema Organization:** Separated schemas (`bronze`, `gold`, `flat_mart`, `skills_mart`, `priority_mart`, `company_mart`) for separation safety.
- **Error Handling:** Strcutured script execution with error, progress and status report.


## Other skills

- **Data Architecture:** Use of `Draw.io` for the representation of the project and tables.
- **English:** Proper use of the lenguague in this project, showing capability of use in work.
- **Version Managment:** `Git` & `Github` for use of branches at work.