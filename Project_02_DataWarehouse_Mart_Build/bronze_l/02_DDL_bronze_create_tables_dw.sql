/*
    --SCRIPT PURPOSE:--
    -- In this script we will create the tables with a star schema for the dw.

    --to run this script by itself in duckdb use:
        .read bronze_l/02_DDL_bronze_create_tables_dw.sql
*/

-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

DROP TABLE IF EXISTS bronze.company_info;
DROP TABLE IF EXISTS bronze.skills1_info;
DROP TABLE IF EXISTS bronze.postsof_jobs;
DROP TABLE IF EXISTS bronze.skills_job_dim;

CREATE OR REPLACE TABLE bronze.company_info (
    company_id  INT,
    name        NVARCHAR(35),
    link        NVARCHAR(50),
    link_google NVARCHAR(40),
    thumbnail   NVARCHAR(40)
);

CREATE OR REPLACE TABLE bronze.skills1_info (
    skill_id  INT,
    skills    NVARCHAR(30),
    type      NVARCHAR(30)
);

CREATE OR REPLACE TABLE bronze.postsof_jobs (
    job_id                INT,
    company_id            INT,
    job_title_short       NVARCHAR(50),
    job_title             NVARCHAR(30),
    job_location          NVARCHAR(30),
    job_via               NVARCHAR(50),
    job_schedule_type     NVARCHAR(30),
    job_work_from_home    BOOLEAN,
    search_location       NVARCHAR(50),
    job_posted_date       TIMESTAMP,
    job_no_degree_mention BOOLEAN,
    job_health_insurance  BOOLEAN,
    job_country           NVARCHAR(30),
    salary_rate           NVARCHAR(30),
    salary_year_avg       DOUBLE,
    salary_hour_avg       DOUBLE
);

CREATE OR REPLACE TABLE bronze.skills_job_dim (
    skill_id  INT,
    job_id INT
);

--This is to verify that the tables were created
SELECT 
    table_name
FROM information_schema.tables
LIMIT 10;
/*
    -- to show the tables use:
        SHOW TABLES; -- this in duckdb

    -- also you can query to verify if colums are correct
*/

