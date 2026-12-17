/*
    -- Script for the creation of the flat_mart

    -- to run this use:
        Project_02_DataWarehouse_Mart_Build/06_DDL_Create_flat_mart.sql
*/

USE project2_dw_marts;

DROP SCHEMA IF EXISTS flat_mart;

CREATE SCHEMA IF NOT EXISTS flat_mart;

DROP TABLE IF EXISTS flat_mart.see;

CREATE TABLE IF NOT EXISTS flat_mart.see AS(
SELECT 
    jpf.job_id,
    cd.company_id,
    jpf.job_title_short,
    jpf.job_title
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.company_name,
    sd.skill_id,
    sd.skill_name,
    sd.type
FROM gold.job_postings_fact AS jpf
LEFT JOIN gold.company_dim AS cd
ON jpf.company_id = cd.company_id
LEFT JOIN gold.skills_job_bridge AS sjb
ON jpf.job_id = sjb.job_id
LEFT JOIN gold.skills_dim AS sd
ON sjb.skill_id = sd.skill_id
LIMIT 5
);

SELECT 
    jpf.job_id,
    sd.skill_id,
    sd.skill_name,
    sd.type
FROM gold.job_postings_fact AS jpf 
LEFT JOIN gold.skills_job_bridge AS sjb
ON jpf.job_id = sjb.job_id
LEFT JOIN gold.skills_dim AS sd
ON sjb.skill_id = sd.skill_id
LIMIT 5;