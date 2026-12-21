/*
    ------WARNING!!----------------
    --Using this script will delete existing tables and data inside of it
    This is the script for drping and creting the gold layer tables so we can have a resudable script

    -- to use this script use:
        .read gold_layer/04_DDL_create_gold_tables.sql
*/

-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

---------------------------------------------------------
--Dropping the gold layer tables
SELECT 'Droping gold.skills_job_bridge' AS dw_status;
DROP TABLE IF EXISTS gold.skills_job_bridge;

SELECT 'Droping gold.job_postings_fact' AS dw_status;
DROP TABLE IF EXISTS gold.job_postings_fact;

SELECT 'Droping gold.company_dim' AS dw_status;
DROP TABLE IF EXISTS gold.company_dim;

SELECT 'Droping gold.skills_dim' AS dw_status;
DROP TABLE IF EXISTS gold.skills_dim;
------------------------------------------------------------

--creating the gold layer tables
SELECT 'Creating gold.company_dim' AS dw_status;
CREATE OR REPLACE TABLE gold.company_dim (
    company_id  INT PRIMARY KEY,
    company_name        NVARCHAR(35),
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT 'Creating gold.skills_dim' AS dw_status;
CREATE OR REPLACE TABLE gold.skills_dim (
    skill_id  INT PRIMARY KEY,
    skill_name    NVARCHAR(30),
    type      NVARCHAR(30),
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT 'Creating gold.job_postings_fact' AS dw_status;
CREATE OR REPLACE TABLE gold.job_postings_fact (
    job_id                INT PRIMARY KEY,
    company_id            INT,
    job_title_short       NVARCHAR(50),
    job_title             NVARCHAR(30),
    job_location          NVARCHAR(30),
    job_via               NVARCHAR(50),
    job_schedule_type     NVARCHAR(30),
    job_work_from_home    BOOLEAN,
    search_location       NVARCHAR(50),
    job_posted_date       TIMESTAMP,
    job_no_degree_mention BOOLEAN,
    job_health_insurance  BOOLEAN,
    job_country           NVARCHAR(30),
    salary_rate           NVARCHAR(30),
    salary_year_avg       DOUBLE,
    salary_hour_avg       DOUBLE,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES gold.company_dim(company_id)
);

SELECT 'Creating gold.skills_job_bridge' AS dw_status;
CREATE OR REPLACE TABLE gold.skills_job_bridge (
    skill_id  INT,
    job_id INT,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (skill_id, job_id),
    FOREIGN KEY (skill_id) REFERENCES gold.skills_dim(skill_id),
    FOREIGN KEY (job_id) REFERENCES gold.job_postings_fact(job_id) 
);

-------------------------------------------------------------
--Now to verify the existence of the gold layer tables

SELECT 
    table_catalog,
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'gold';