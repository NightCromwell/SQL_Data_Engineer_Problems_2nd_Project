/*
    ---------WARNING--------------
    --This script could wipe outdata from the database be carefull--

    -- In this script we will clean the unwanted data, change names of tables and colums to be
       friendlier with our customers. 

    -- to use this script use:
        .read  gold_layer/05_DDL_gold_insert_usable_data.sql

*/
-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

--Truncating tables before load
SELECT '-------truncating company_dim------' AS dw_status;
TRUNCATE TABLE gold.company_dim;

SELECT '-------truncating skills_dim------' AS dw_status;
TRUNCATE TABLE gold.skills_dim;

SELECT '-------truncating job_postings_fact------' AS dw_status;
TRUNCATE TABLE gold.job_postings_fact;

SELECT '-------truncating skills_job_bridge-----' AS dw_status;
TRUNCATE TABLE gold.skills_job_bridge;
--------------------------------------------------------------------------------

--INSERTING DATA INTO GOLD TABLES

--inserting into company
SELECT '-------Inserting into gold.company_dim------' AS dw_status;

INSERT INTO gold.company_dim (company_id, company_name)
SELECT 
    company_id,
    name
FROM bronze.company_info
WHERE company_id IS NOT NULL;

-----------------------------------------------------------------
--Inserting into skills
SELECT '-------inserting into gold.skills.dim-----' AS dw_status;
INSERT INTO gold.skills_dim (skill_id, skill_name, type)
SELECT 
    skill_id,
    skills,
    type
FROM bronze.skills1_info
WHERE skills IS NOT NULL OR type IS NOT NULL;

--------------------------------------------------------------------------------------

--Inserting inyo jobs
SELECT '-------inserting into gold.job_postings_fact------' AS dw_status;
INSERT INTO gold.job_postings_fact(
        job_id, company_id, job_title_short, job_title, job_location, job_via,
        job_schedule_type, job_work_from_home, search_location, job_posted_date,
        job_no_degree_mention, job_health_insurance, job_country, salary_rate,
        salary_year_avg, salary_hour_avg)
SELECT 
    job_id, company_id, job_title_short, job_title, job_location, job_via,
    job_schedule_type, job_work_from_home, search_location, job_posted_date,
    job_no_degree_mention, job_health_insurance, job_country, salary_rate,
    salary_year_avg, salary_hour_avg
FROM bronze.postsof_jobs;

---------------------------------------------------------------------------------

--inserting last table
SELECT '-------inserting into skills_job_bridge------' AS dw_status;
INSERT INTO gold.skills_job_bridge (skill_id, job_id)
SELECT 
    skill_id,
    job_id
FROM bronze.skills_job_dim;

--------------------------------------------------------

-- Showing some samples so we can verify that the tables are correct
SELECT '-------Little sample from: gold.company_dim------' AS dw_status;
SELECT 
    *
FROM gold.company_dim
LIMIT 5;

SELECT '-------Little sample from: gold.skills_dim------' AS dw_status;
SELECT 
    *
FROM gold.skills_dim
LIMIT 5;

SELECT '-------Little sample from: gold.job_postings_fact------' AS dw_status;
SELECT 
    *
FROM gold.job_postings_fact
LIMIT 5;

SELECT '-------Little sample from: gold.skills_job_bridge------' AS dw_status;
SELECT 
    *
FROM gold.skills_job_bridge
LIMIT 5;