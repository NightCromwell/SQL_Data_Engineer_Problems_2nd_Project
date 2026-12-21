/*
    -- this script is for the priotity mart snapshot and roles that will help us to know
    -- identify how many jobs are in our preferred roles and having a good update system.

    -- to run this script use:
        .read Project_02_DataWarehouse_Mart_Build/08_DDL_create_priority_mart.sql
*/
-- USE project2_dw_marts; -- in case we use local
USE md_dw_marts; -- in md

SELECT '---Dropping schema priority_mart---' AS dw_status; 
DROP SCHEMA IF EXISTS priority_mart CASCADE;

SELECT '---Creating schema priority_mart---' AS dw_status; 
CREATE SCHEMA IF NOT EXISTS priority_mart;

-- First we will vreate the priority roles table
SELECT '---Creating table priority_mart.priority_roles---' AS dw_status;
CREATE OR REPLACE TABLE priority_mart.priority_roles (
    role_id INT PRIMARY KEY,
    role_name NVARCHAR(30),
    priority_lvl INT
);

INSERT INTO priority_mart.priority_roles (role_id, role_name, priority_lvl)
VALUES 
    (1, 'Data Engineer', 2),
    (2, 'Senior Data Engineer', 1),
    (3, 'Software Engineer', 3);

SELECT *
FROM priority_mart.priority_roles;

---------------------------------------------------------------------
-- Creating the priority roles snapshot that we will use to get the insights
SELECT '---Creating table priority_mart.priority_jobs_snapshot---' AS dw_status;
CREATE OR REPLACE TABLE priority_mart.priority_jobs_snapshot (
    job_id          INT PRIMARY KEY,
    job_title_short NVARCHAR(35),
    company_name    NVARCHAR(25),
    job_posted_date TIMESTAMP,
    salary_year_avg DOUBLE,
    priority_lvl    INT,
    dwh_updated_at  TIMESTAMP
);

INSERT INTO priority_mart.priority_jobs_snapshot (
    job_id,
    job_title_short,
    company_name,
    job_posted_date,
    salary_year_avg,
    priority_lvl,
    dwh_updated_at
)
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    pr.priority_lvl,
    CURRENT_TIMESTAMP
FROM gold.job_postings_fact AS jpf
LEFT JOIN gold.company_dim AS cd
ON jpf.company_id = cd.company_id
INNER JOIN priority_mart.priority_roles AS pr
ON jpf.job_title_short = pr.role_name;

SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(dwh_updated_at) AS dwh_updated_at
FROM priority_mart.priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;