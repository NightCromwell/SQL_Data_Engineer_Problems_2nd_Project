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
--Init Schemas

-- USE project2_dw_marts; --local
USE md_dw_marts; -- in md

DROP SCHEMA IF EXISTS bronze CASCADE;
DROP SCHEMA IF EXISTS gold CASCADE;

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS gold;

SELECT   
     catalog_name,
     schema_name
FROM information_schema.schemata
WHERE catalog_name = 'project2_dw_marts';
---------------------------------------------------------------------------------
/* 
     --to know if the database is created use:
          .databases --duckdb
     --to show the schemas use:
          SELECT   
               catalog_name,
               schema_name
          FROM information_schema.schemata
          WHERE catalog_name = 'project2_dw_marts';
*/