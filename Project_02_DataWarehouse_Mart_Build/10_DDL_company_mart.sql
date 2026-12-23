/*
    -- this script is for the company mart that will help us to know ....

    -- to run this script use:
        .read Project_02_DataWarehouse_Mart_Build\10_DDL_company_mart.sql
*/

------- WE ARE IN THE fact table !!!!!!!!

-- USE project2_dw_marts -- localdb
USE md_dw_marts; -- for motherduck


-- Creating the schema
SELECT '---Dropping company mart schema---' AS dw_status;
DROP SCHEMA IF EXISTS company_mart CASCADE;


SELECT '---Creating company mart schema---' AS dw_status;
CREATE SCHEMA IF NOT EXISTS company_mart;

------------------------------------------------------------------------------
--=============================================================================
----------------------------------------------------------------------------------

-- Creating the dimention tables

SELECT '--- Creating job title short dim---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.dim_job_title_short (
    job_title_short_id INT PRIMARY KEY,
    job_title_short NVARCHAR(40)
);


SELECT '--- Creating job title dim---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.dim_job_title (
    job_title_id INT PRIMARY KEY,
    job_title NVARCHAR(80)
);


SELECT '--- Creating company dim---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.dim_company (
    company_id INT PRIMARY KEY,
    company_name NVARCHAR(30)
);


SELECT '--- Creating location dim---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.dim_location (
    location_id INT PRIMARY KEY,
    job_country NVARCHAR(30),
    job_location NVARCHAR(40)
);


SELECT '--- Creating date month dim---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.dim_date_month (
    month_start_date DATE PRIMARY KEY,
    year INT,
    month INT
);

----------  INSERTING into the different dimentional tables --------------------------
SELECT '--- Inserting job title short dim---' AS dw_status;
INSERT INTO company_mart.dim_job_title_short (job_title_short_id, job_title_short)
WITH CTE_job_titles AS (
    SELECT DISTINCT
        job_title_short
    FROM gold.job_postings_fact
)

SELECT 
    ROW_NUMBER() OVER (ORDER BY job_title_short) AS job_title_short_id,
    job_title_short
FROM CTE_job_titles
ORDER BY job_title_short;


SELECT '--- Inserting job title dim---' AS dw_status;
INSERT INTO company_mart.dim_job_title(job_title_id, job_title)
WITH CTE_job_titles_2 AS (
    SELECT 
        job_title
    FROM gold.job_postings_fact
    WHERE job_title IS NOT NULL
)

SELECT 
    ROW_NUMBER() OVER (ORDER BY job_title) AS job_title_id,
    job_title
FROM CTE_job_titles_2
ORDER BY job_title;


SELECT '--- Inserting company dim---' AS dw_status;
INSERT INTO company_mart.dim_company(company_id, company_name)
SELECT 
    company_id,
    company_name
FROM gold.company_dim;


SELECT '--- Inserting into location dim---' AS dw_status;
INSERT INTO company_mart.dim_location (location_id, job_country, job_location)
WITH CTE_job_locations AS (
    SELECT DISTINCT
        job_country,
        job_location
    FROM gold.job_postings_fact
    WHERE job_location IS NOT NULL AND job_country IS NOT NULL
    ORDER BY job_country, job_location
)

SELECT 
     ROW_NUMBER() OVER (ORDER BY job_country, job_location) AS location_id,
    job_country,
    job_location
FROM CTE_job_locations
ORDER BY location_id ASC;


SELECT '--- Inserting into date month dim---' AS dw_status;
INSERT INTO company_mart.dim_date_month (month_start_date, year, month)
SELECT DISTINCT
    CAST(DATETRUNC('MONTH', job_posted_date) AS DATE) AS month_start_date,
    YEAR(job_posted_date) AS year, 
    MONTH(job_posted_date) AS month
FROM gold.job_postings_fact
WHERE job_posted_date IS NOT NULL
ORDER BY year, month;
--------------------------------------------------------------------------------------
--=================================================================================
----------------------------------------------------------------------------------

-- Creating the bridge tables
SELECT '--- Creating bridge job title ---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.bridge_job_title (
    job_title_short_id INT,
    job_title_id INT,
    PRIMARY KEY (job_title_short_id, job_title_id),
    FOREIGN KEY (job_title_short_id) REFERENCES company_mart.dim_job_title_short(job_title_short_id),
    FOREIGN KEY (job_title_id) REFERENCES company_mart.dim_job_title(job_title_id)
);


SELECT '--- Creating bridge company location---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.bridge_company_location (
    company_id INT,
    location_id INT,
    PRIMARY KEY (company_id, location_id),
    FOREIGN KEY (company_id) REFERENCES company_mart.dim_company(company_id),
    FOREIGN KEY (location_id) REFERENCES company_mart.dim_location(location_id)
);

-- Inserting into the bridge tables

SELECT '--- Inserting into bridge job title ---' AS dw_status;
INSERT INTO company_mart.bridge_job_title (job_title_short_id, job_title_id)
SELECT DISTINCT
    djts.job_title_short_id,
    djt.job_title_id
FROM gold.job_postings_fact AS jpf
INNER JOIN company_mart.dim_job_title_short AS djts
ON jpf.job_title_short = djts.job_title_short
INNER JOIN company_mart.dim_job_title AS djt
ON jpf.job_title = djt.job_title
WHERE jpf.job_title_short IS NOT NULL AND jpf.job_title IS NOT NULL;


SELECT '--- Inserting into bridge company location ---' AS dw_status;
INSERT INTO company_mart.bridge_company_location (company_id, location_id)
SELECT DISTINCT
    jpf.company_id,
    dl.location_id
FROM gold.job_postings_fact AS jpf
INNER JOIN company_mart.dim_location AS dl
ON jpf.job_country = dl.job_country AND jpf.job_location = dl.job_location
WHERE jpf.company_id IS NOT NULL;

-----------------------------------------------------------------------------------------


-- Crerating and inserting the fact table

SELECT '--- Creating fact hiring monthly table ---' AS dw_status;
CREATE OR REPLACE TABLE company_mart.fact_company_hiring_monthly (
    company_id INT,
    job_title_short_id INT,
    job_country NVARCHAR(30),
    month_start_date DATE,
    postings_count INT,
    median_salary_year DOUBLE,
    min_salary_year DOUBLE,
    max_salary_year DOUBLE,
    remote_share DOUBLE, 
    health_insurance_share DOUBLE,
    no_degree_mention_share DOUBLE,
    PRIMARY KEY (company_id, job_title_short_id, job_country, month_start_date),
    FOREIGN KEY (company_id) REFERENCES company_mart.dim_company(company_id),
    FOREIGN KEY (job_title_short_id) REFERENCES company_mart.dim_job_title_short(job_title_short_id),
    FOREIGN KEY (month_start_date) REFERENCES company_mart.dim_date_month(month_start_date)
);


SELECT '--- Inserting into fact hiring montly ---' AS dw_status;
INSERT INTO company_mart.fact_company_hiring_monthly (
    company_id,
    job_title_short_id,
    job_country,
    month_start_date,
    postings_count,
    median_salary_year,
    min_salary_year,
    max_salary_year,
    remote_share,
    health_insurance_share,
    no_degree_mention_share
)
WITH CTE_job_postings_info AS (
    SELECT
        jpf.company_id,
        djts.job_title_short_id,
        jpf.job_country,
        CAST(DATETRUNC('MONTH', jpf.job_posted_date) AS DATE) AS month_start_date,
        jpf.salary_year_avg,
        CASE jpf.job_work_from_home WHEN TRUE THEN 1.0 ELSE 0.0 END AS is_remote,
        CASE jpf.job_health_insurance WHEN TRUE THEN 1.0 ELSE 0.0 END AS has_health_insurance,
        CASE jpf.job_no_degree_mention WHEN TRUE THEN 1.0 ELSE 0.0 END AS no_degree_required
    FROM gold.job_postings_fact AS jpf
    INNER JOIN company_mart.dim_job_title_short AS djts
    ON jpf.job_title_short = djts.job_title_short
    WHERE jpf.company_id IS NOT NULL AND jpf.job_posted_date IS NOT NULL AND jpf.job_country IS NOT NULL
)

SELECT 
    company_id,
    job_title_short_id,
    job_country,
    month_start_date,
    COUNT(*) AS postings_count,
    MEDIAN(salary_year_avg) AS median_salary_year,
    MIN(salary_year_avg) AS min_salary_year,
    MAX(salary_year_avg) AS max_salary_year,
    AVG(is_remote) AS remote_share,
    AVG(has_health_insurance) AS health_insurance_share,
    AVG(no_degree_required) AS no_degree_mention_share
FROM CTE_job_postings_info
GROUP BY company_id, job_title_short_id, job_country, month_start_date;

----------------------------------------------------------------------------------
--=============================================================================
----------------------------------------------------------------------------

-- Queries to check if everithing is correct
SELECT *
FROM company_mart.dim_job_title_short;

SELECT *
FROM company_mart.dim_job_title
LIMIT 6;

SELECT *
FROM company_mart.dim_company
LIMIT 6;

SELECT *
FROM company_mart.dim_location
LIMIT 10;

SELECT *
FROM company_mart.dim_date_month;

SELECT *
FROM company_mart.bridge_job_title
LIMIT 10;

SELECT *
FROM company_mart.bridge_company_location
LIMIT 10;

SELECT *
FROM company_mart.fact_company_hiring_monthly
LIMIT 10;