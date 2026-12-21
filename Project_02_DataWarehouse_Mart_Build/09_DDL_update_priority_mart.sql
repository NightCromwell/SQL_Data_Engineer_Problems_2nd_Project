/*
    -- this script is for updating the prioriry mart in case we need to have new information
    -- depending in the parameters that we want.

    -- to run this use:
        .read Project_02_DataWarehouse_Mart_Build/09_DDL_update_priority_mart.sql
*/
USE md_dw_marts; -- in md
SELECT '---Updating Data Engineer priority to 1---' AS dw_status;
UPDATE priority_mart.priority_roles
SET priority_lvl = 1
WHERE role_id = 1;

SELECT '---Adding Data Scientist priority to 3  ---' AS dw_status;
INSERT INTO priority_mart.priority_roles (role_id, role_name, priority_lvl)
VALUES (4, 'Data Scientist', 3);

SELECT *
FROM priority_mart.priority_roles;  

------------------------------------------------

SELECT '---creating temp table for priority mart ---' AS dw_status;
CREATE OR REPLACE TEMP TABLE src_tempt_priority_jobs AS 
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    pr.priority_lvl,
    CURRENT_TIMESTAMP AS dwh_updated_at
FROM gold.job_postings_fact AS jpf
LEFT JOIN gold.company_dim AS cd
ON jpf.company_id = cd.company_id
INNER JOIN priority_mart.priority_roles AS pr
ON jpf.job_title_short = pr.role_name;

--BATCH V2 using MERGE INTO

SELECT '--- Merging new values to jobs snapshot ---' AS dw_status;
MERGE INTO priority_mart.priority_jobs_snapshot AS tgt
USING src_tempt_priority_jobs AS src
ON tgt.job_id = src.job_id

WHEN MATCHED AND tgt.priority_lvl != src.priority_lvl THEN 
    UPDATE SET 
        priority_lvl = src.priority_lvl,
        dwh_updated_at = src.dwh_updated_at
        
WHEN NOT MATCHED THEN
    INSERT (
        job_id,
        job_title_short,
        company_name,
        job_posted_date,
        salary_year_avg,
        priority_lvl,
        dwh_updated_at
    )
    VALUES (
        src.job_id,
        src.job_title_short,
        src.company_name,
        src.job_posted_date,
        src.salary_year_avg,
        src.priority_lvl,
        src.dwh_updated_at
    )

WHEN NOT MATCHED BY SOURCE THEN DELETE;

--Quetyng results
SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(dwh_updated_at) AS dwh_updated_at
FROM priority_mart.priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;
