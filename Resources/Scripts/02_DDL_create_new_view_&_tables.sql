/*
    In this script we create the -- view and the 232 tables

    .read Resources/Scripts/02_DDL_create_new_view_&_tables.sql
*/

USE jobs_mart;

DROP TABLE IF EXISTS staging.job_posts_flat;

CREATE TABLE IF NOT EXISTS staging.job_posts_flat AS (
SELECT 
    cd.company_id,
    cd.name AS company_name,
    jpf.job_id,
    jpf.job_title_short,
    jpf.job_title,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
ON jpf.company_id = cd.company_id
);

DROP VIEW IF EXISTS main.priority_roles_flat_view;

CREATE VIEW IF NOT EXISTS main.priority_roles_flat_view AS (
SELECT 
    jpf.*,
    pr.*
FROM staging.job_posts_flat AS jpf
INNER JOIN staging.priority_roles AS pr
ON jpf.job_title_short = pr.role_name
WHERE pr.priority_lvl = 1
);

/*
SELECT 
    job_title_short,
    COUNT(*) AS Number_of_jobs_per_title
FROM main.priority_roles_flat_view
GROUP BY job_title_short;
*/