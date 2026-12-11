
/*
    .read Resources/Scripts/04_DDL_Manage_priority_roles_snapshot.sql

    Script used for do a full batch procesing (inserting, updating, deleting) the priority roles snapshot table.
    using a temp table.
*/

--Creating the src table by creating a temporate table with the most recent data.
CREATE OR REPLACE TEMP TABLE src_tempt_priority_jobs AS 
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.name AS company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    pr.priority_lvl,
    CURRENT_TIMESTAMP AS dwh_updated_at
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
ON jpf.company_id = cd.company_id
INNER JOIN jobs_mart.staging.priority_roles AS pr
ON jpf.job_title_short = pr.role_name;

/*
 -- The Next are commented because we will intead be using a Merge statment to manage this batch

 --BATCH V1
--===============================================================================
--Here we UPDATE the tgt table if nedded.
UPDATE main.priority_jobs_snapshot AS tgt
SET 
    priority_lvl = src.priority_lvl,
    dwh_updated_at = src.dwh_updated_at
FROM src_tempt_priority_jobs AS src
WHERE tgt.job_id = src.job_id AND tgt.priority_lvl != src.priority_lvl;

--================================================================================
--Here We INSERT into the table new rows from the source that are not in the target table
INSERT INTO main.priority_jobs_snapshot AS tgt (
    job_id,
    job_title_short,
    company_name,
    job_posted_date,
    salary_year_avg,
    priority_lvl,
    dwh_updated_at
)
SELECT 
    src.job_id,
    src.job_title_short,
    src.company_name,
    src.job_posted_date,
    src.salary_year_avg,
    src.priority_lvl,
    src.dwh_updated_at
FROM src_tempt_priority_jobs AS src
WHERE NOT EXISTS (

        SELECT 1
        FROM main.priority_jobs_snapshot AS tgt
        WHERE tgt.job_id = src.job_id
);

--===================================================================
--Here We Delete the rows that are not in the new source
DELETE FROM main.priority_jobs_snapshot AS tgt
WHERE NOT EXISTS (
    SELECT 1 
    FROM src_tempt_priority_jobs AS src
    WHERE src.job_id = tgt.job_id
);

--====================================================
*/

--BATCH V2 using MERGE INTO

MERGE INTO main.priority_jobs_snapshot AS tgt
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
FROM main.priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;