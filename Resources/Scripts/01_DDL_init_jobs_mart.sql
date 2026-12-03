/* Creation of databases

-- .read Resources/Scripts/01_DDL_init_jobs_mart.sql
    -- read. (file name) could be used to know if your script is reusable and doesn't generate any errors. 
*/

--USE data_jobs;

--DROP DATABASE IF EXISTS jobs_mart;

--CREATE DATABASE IF NOT EXISTS jobs_mart;

USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

--=)===========================================================================

--SELECT * FROM duckdb_sequences();
DROP SEQUENCE IF EXISTS staging.stg_pr_roleid CASCADE;

CREATE SEQUENCE IF NOT EXISTS staging.stg_pr_roleid START 1 INCREMENT 1;

DROP TABLE IF EXISTS staging.priority_roles;

CREATE TABLE IF NOT EXISTS staging.priority_roles (
    role_id INT PRIMARY KEY DEFAULT nextval('staging.stg_pr_roleid'),
    role_name NVARCHAR(35)
);

--============================================
--Inserting 

TRUNCATE TABLE staging.priority_roles;

INSERT INTO staging.priority_roles (role_name)
VALUES ('Data Engineer'),
    ('Senior Data Engineer'),
    ('Data Analyst'),
    ('Software Engineer');

ALTER TABLE staging.priority_roles
ADD COLUMN priority_lvl INT DEFAULT 3;

UPDATE staging.priority_roles
SET priority_lvl = 2
WHERE role_id = 4;

UPDATE staging.priority_roles
SET priority_lvl = 1
WHERE role_id IN (1, 2);

DELETE FROM staging.priority_roles
WHERE role_id = 5;

SELECT *
FROM staging.priority_roles;