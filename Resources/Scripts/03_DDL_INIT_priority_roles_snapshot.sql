-- .read Resources/Scripts/03_DDL_INIT_priority_roles_snapshot.sql

CREATE OR REPLACE TABLE main.priority_jobs_snapshot (
    job_id          INT PRIMARY KEY,
    job_title_short NVARCHAR(35),
    company_name    NVARCHAR(25),
    job_posted_date TIMESTAMP,
    salary_year_avg DOUBLE,
    priority_lvl    INT,
    dwh_updated_at  TIMESTAMP
);

INSERT INTO main.priority_jobs_snapshot (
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
    cd.name AS company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    pr.priority_lvl,
    CURRENT_TIMESTAMP
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
ON jpf.company_id = cd.company_id
INNER JOIN jobs_mart.staging.priority_roles AS pr
ON jpf.job_title_short = pr.role_name;

SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(dwh_updated_at) AS dwh_updated_at
FROM main.priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;