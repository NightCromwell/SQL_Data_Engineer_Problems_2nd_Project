/*
    -- this script id for the creation of the skills mart that help us to know the best skills in 
    -- different periods of time to master for having the best isea of the market.

    -- to run this script use:
        .read Project_02_DataWarehouse_Mart_Build/07_DDL_create_skills_mart.sql
*/

-- USE project2_dw_marts; -- local
USE md_dw_marts; -- in md

SELECT '---Dropping schema skills_mart---' AS dw_status; 
DROP SCHEMA IF EXISTS skills_mart CASCADE;

SELECT '---Creating schema skills_mart---' AS dw_status; 
CREATE SCHEMA IF NOT EXISTS skills_mart;

SELECT '---Creating table skills_mart.dim_skills---' AS dw_status;
CREATE OR REPLACE TABLE skills_mart.dim_skills (
    skill_id INT PRIMARY KEY,
    skill_name NVARCHAR(30),
    type NVARCHAR(40)
);

INSERT INTO skills_mart.dim_skills (skill_id, skill_name, type)
SELECT 
    skill_id,
    skill_name,
    type
FROM gold.skills_dim;

SELECT *
FROM skills_mart.dim_skills
LIMIT 5;

-- Doing the date time table
SELECT '---Creating table skills_mart.dim_dates---' AS dw_status;
CREATE OR REPLACE TABLE skills_mart.dim_dates(
    month_start_date DATE PRIMARY KEY,
    year_date INT,
    month_date INT,
    quarter_date INT,
    quarter_name VARCHAR(3),
    year_quarter VARCHAR(10)
);

INSERT INTO skills_mart.dim_dates (month_start_date, year_date, month_date, quarter_date, quarter_name, year_quarter)
SELECT DISTINCT
    CAST(DATE_TRUNC('MONTH', job_posted_date) AS DATE) AS month_start_date,
    YEAR(job_posted_date) AS year_date,
    MONTH(job_posted_date) AS month_date,
    QUARTER(job_posted_date) AS quarter_date,
    CONCAT('Q', CAST(QUARTER(job_posted_date) AS VARCHAR)) AS quarter_name,
    CONCAT(CAST(YEAR(job_posted_date) AS VARCHAR), '-Q',CAST(QUARTER(job_posted_date) AS VARCHAR)) AS year_quarter
FROM gold.job_postings_fact
ORDER BY month_start_date;

SELECT *
FROM skills_mart.dim_dates;

-- Creating the fact main table
SELECT '---Creating table skills_mart.fact_skills_demand_montly--' AS dw_status;
CREATE OR REPLACE TABLE skills_mart.fact_skills_demand_montly (
    skill_id INT,
    month_start_date DATE,
    job_title_short NVARCHAR(50),
    total_post_count INT,
    total_remote_count INT,
    total_degree_count INT,
    total_insurance_count INT,
    PRIMARY KEY (skill_id, month_start_date, job_title_short),
    FOREIGN KEY (skill_id) REFERENCES skills_mart.dim_skills(skill_id),
    FOREIGN KEY (month_start_date) REFERENCES skills_mart.dim_dates(month_start_date)
);

INSERT INTO skills_mart.fact_skills_demand_montly (
    skill_id,
    month_start_date,
    job_title_short,
    total_post_count,
    total_remote_count,
    total_degree_count,
    total_insurance_count
)
WITH CTE_job_postings_prep AS (
    SELECT 
        sjb.skill_id,
        CAST(DATE_TRUNC('MONTH', jpf.job_posted_date) AS DATE) AS month_start_date,
        jpf.job_title_short,
        CASE jpf.job_work_from_home WHEN TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE jpf.job_no_degree_mention WHEN TRUE THEN 1 ELSE 0 END AS degree_need,
        CASE jpf.job_health_insurance WHEN TRUE THEN 1 ELSE 0 END AS insurance
    FROM gold.job_postings_fact AS jpf
    INNER JOIN gold.skills_job_bridge AS sjb
    ON jpf.job_id = sjb.job_id
)

SELECT 
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS total_post_count,
    SUM(is_remote) AS total_remote_count,
    SUM(degree_need) AS total_degree_count,
    SUM(insurance) AS total_insurance_count
FROM CTE_job_postings_prep
GROUP BY ALL
ORDER BY skill_id, month_start_date, job_title_short;

SELECT * AS samples
FROM skills_mart.fact_skills_demand_montly
LIMIT 10;