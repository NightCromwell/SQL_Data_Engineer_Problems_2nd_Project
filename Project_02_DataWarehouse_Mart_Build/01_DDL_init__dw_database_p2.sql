/*
                ------WARNING---
    --RUNNING THIS SCRIPT WILL DELETE THE ENTIRE DATAWAREHOUSE IF EXISTS.--
    --SO ALL DATA CAN BE LOST IN THE PROCESS--
    --BACKUPS RECOMMENDED IF NECESARY--

    --SCRIPT PURPOSE--
    In this script we will create the database for the datawarehouse that we will be using and 
    the scehemas in it.

    to run this script by itself in duckdb use:
         .read Project_02_DataWarehouse_Mart_Build\01_DDL_init__dw_database_p2.sql
*/

-- USE master; --in case we use other data

------------------------------------------------
--Deleting and creating database dw and schemas
USE data_jobs; --this one is just for me

DROP DATABASE IF EXISTS job_postings_warehouse;

CREATE DATABASE IF NOT EXISTS job_postings_warehouse;

USE job_postings_warehouse;

DROP SCHEMA IF EXISTS bronze;
DROP SCHEMA IF EXISTS silver;
DROP SCHEMA IF EXISTS gold;

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
---------------------------------------------------------------------------------
/* 
     --to know if the database is created use:
          .databases --duckdb
     --to show the schemas use:
          SELECT   
               catalog_name,
               schema_name
          FROM information_schema.schemata
          WHERE catalog_name = 'job_postings_warehouse';