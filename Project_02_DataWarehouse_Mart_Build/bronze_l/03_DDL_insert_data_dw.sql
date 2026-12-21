/*
    In this script we will insert the raw data in csv's into the bronze tables

    --to run this use:
        .read bronze_l/03_DDL_insert_data_dw.sql
*/

------------------------------------------------
-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

--Truncating tables before load
SELECT '-------truncating company_info------' AS dw_status;
TRUNCATE TABLE bronze.company_info;

SELECT '-------truncating skills1_info------' AS dw_status;
TRUNCATE TABLE bronze.skills1_info;

SELECT '-------truncating postof_jobs------' AS dw_status;
TRUNCATE TABLE bronze.postsof_jobs;

SELECT '-------truncating skills_job_dim------' AS dw_status;
TRUNCATE TABLE bronze.skills_job_dim;

--Inserting the data
SELECT '-------loading company_info------' AS dw_status;
INSERT INTO bronze.company_info (company_id, name, link, link_google, thumbnail)
SELECT 
    company_id,
    name, 
    link,
    link_google,
    thumbnail
FROM read_csv(
        'https://storage.googleapis.com/sql_de/company_dim.csv',
        AUTO_DETECT = true,
        HEADER = true);

SELECT 
    COUNT(*) AS company_info_insertions
FROM bronze.company_info;

-----------------------------------------------------------------
--Inserting into skills
SELECT '-------loading skills1_info------' AS dw_status;
INSERT INTO bronze.skills1_info(skill_id, skills, type)
SELECT 
    skill_id,
    skills,
    type
FROM read_csv(
        'https://storage.googleapis.com/sql_de/skills_dim.csv',
        AUTO_DETECT = true,
        HEADER = true);

SELECT 
    COUNT(*) AS skills1_info_insertions
FROM bronze.skills1_info;

--------------------------------------------------------------------------------------

--Inserting inyo jobs
SELECT '-------loading postof_jobs------' AS dw_status;
INSERT INTO bronze.postsof_jobs(
        job_id, company_id, job_title_short, job_title, job_location, job_via,
        job_schedule_type, job_work_from_home, search_location, job_posted_date,
        job_no_degree_mention, job_health_insurance, job_country, salary_rate,
        salary_year_avg, salary_hour_avg)
SELECT 
    job_id, company_id, job_title_short, job_title, job_location, job_via,
    job_schedule_type, job_work_from_home, search_location, job_posted_date,
    job_no_degree_mention, job_health_insurance, job_country, salary_rate,
    salary_year_avg, salary_hour_avg
FROM read_csv(
        'https://storage.googleapis.com/sql_de/job_postings_fact.csv',
        AUTO_DETECT = true,
        HEADER = true);

SELECT 
    COUNT(*) AS postsof_jobs_insertions
FROM bronze.postsof_jobs;

---------------------------------------------------------------------------------

--inserting last table
SELECT '-------loading skills_job_dim------' AS dw_status;
INSERT INTO bronze.skills_job_dim (skill_id, job_id)
SELECT 
    skill_id,
    job_id
FROM read_csv(
        'https://storage.googleapis.com/sql_de/skills_job_dim.csv',
        AUTO_DETECT = true,
        HEADER = true);

SELECT 
    COUNT(*) AS skills_job_dim_insertions
FROM bronze.skills_job_dim;