/*
    -- Script for the creation of the flat_mart

    -- to run this use:
        Project_02_DataWarehouse_Mart_Build/06_DDL_Create_flat_mart.sql
*/

-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

SELECT '---Dropping schema flat_mart---' AS dw_status; 
DROP SCHEMA IF EXISTS flat_mart CASCADE;

SELECT '---Creatingschema flat_mart---' AS dw_status; 
CREATE SCHEMA IF NOT EXISTS flat_mart;

SELECT '---Creating and inserting into table flat_mart.job_postings---' AS dw_status; 
CREATE OR REPLACE TABLE flat_mart.job_postings AS(
SELECT 
    jpf.job_id,
    cd.company_id,
    jpf.job_title_short,
    jpf.job_title,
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
    ARRAY_AGG(
        STRUCT_PACK(
                s_type := sd.type,
                s_name := sd.skill_name
            )
        ) AS array_struct_skills
FROM gold.job_postings_fact AS jpf
LEFT JOIN gold.company_dim AS cd
ON jpf.company_id = cd.company_id
LEFT JOIN gold.skills_job_bridge AS sjb
ON jpf.job_id = sjb.job_id
LEFT JOIN gold.skills_dim AS sd
ON sjb.skill_id = sd.skill_id
GROUP BY ALL
);

-- to see all the records in the table
SELECT 'Flat Mart Job Postings' AS table_name, COUNT(*) AS record_count FROM flat_mart.job_postings;

-- To verify if this worked here we check a little sample of the table
SELECT *
FROM flat_mart.job_postings --flat_mart.see
LIMIT 5;