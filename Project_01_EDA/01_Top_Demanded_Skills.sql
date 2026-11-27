/*
    - EDA 01 Know top skills for a data engineer (senior, junior and intermediate) and a software engineer.
    - Focus in north america postings (USA, Mexico, Canada)and in remote jobs pstings.
    - Check and remark the diferences in the countries and remote.

    - Also doing the same just for mexico and usa.
     
    This query help you to know the skills that can help you get a job in a north america country.
*/

--=================================================================================================
------------------------------NORTH AMERICA-----------------------------------------

--Query for the North America Market
SELECT 
    --jpf.job_id,
    --jpf.company_id,
    --jpf.job_title_short,
    -- jpf.job_country,
    sd.skills,
    COUNT(sd.skills) AS Times_this_appear
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer', 'Software Engineer', 'Senior Data Engineer')
AND jpf.job_country IN ('United States', 'Mexico', 'Canada')
GROUP BY sd.skills
ORDER BY Times_this_appear DESC
LIMIT 10;

/*
--Results for the North America market
┌────────────┬───────────────────┐
│   skills   │ Times_this_appear │
│  varchar   │       int64       │
├────────────┼───────────────────┤
│ sql        │             95958 │
│ python     │             94310 │
│ aws        │             60963 │
│ azure      │             50702 │
│ spark      │             46781 │
│ java       │             34990 │
│ snowflake  │             33996 │
│ databricks │             26370 │
│ scala      │             26240 │
│ kafka      │             26102 │
└────────────┴───────────────────┘
*/

--Just Data Engineer (No Sernior) in North America
SELECT 
    sd.skills,
    COUNT(sd.skills) AS Times_this_appear
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Senior Data Engineer')
AND jpf.job_country IN ('United States', 'Mexico', 'Canada')
GROUP BY sd.skills
ORDER BY Times_this_appear DESC
LIMIT 10;

/*
-- Query results:
┌────────────┬───────────────────┐
│   skills   │ Times_this_appear │
│  varchar   │       int64       │
├────────────┼───────────────────┤
│ sql        │             72170 │
│ python     │             69612 │
│ aws        │             43521 │
│ azure      │             37427 │
│ spark      │             33685 │
│ snowflake  │             24444 │
│ java       │             23693 │
│ databricks │             20097 │
│ scala      │             18481 │
│ kafka      │             17580 │
└────────────┴───────────────────┘
*/

--===========================================================================================
------------------------------------Just USA------------------------------------------------- 

SELECT 
    sd.skills,
    COUNT(sd.skills) AS Times_this_appear
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer')
AND jpf.job_country IN ('United States')
GROUP BY sd.skills
ORDER BY Times_this_appear DESC
LIMIT 10;

/*
--Query Results:
┌────────────┬───────────────────┐
│   skills   │ Times_this_appear │
│  varchar   │       int64       │
├────────────┼───────────────────┤
│ sql        │             56933 │
│ python     │             55159 │
│ aws        │             35698 │
│ azure      │             29236 │
│ spark      │             26768 │
│ snowflake  │             19996 │
│ java       │             19405 │
│ databricks │             15430 │
│ scala      │             14921 │
│ kafka      │             14688 │
└────────────┴───────────────────┘
*/

--=========================================================================================
----------------------Just Mexico-----------------------------------------

SELECT 
    sd.skills,
    COUNT(jpf.*) AS Times_this_appear
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer')
AND jpf.job_country IN ('Mexico')
GROUP BY sd.skills
ORDER BY Times_this_appear DESC
LIMIT 10;

/*
--Query results in Mexico:
┌────────────┬───────────────────┐
│   skills   │ Times_this_appear │
│  varchar   │       int64       │
├────────────┼───────────────────┤
│ sql        │              5892 │
│ python     │              5486 │
│ azure      │              2864 │
│ aws        │              2786 │
│ spark      │              2463 │
│ java       │              1548 │
│ airflow    │              1524 │
│ snowflake  │              1463 │
│ databricks │              1432 │
│ gcp        │              1360 │
└────────────┴───────────────────┘
*/
--===================================================================================

/*
-------CONCLUTIONS------------------
    - SQL and Python are by far the two most demanded skills for data engineers.
    - Then the cloud platforms ("aws", "azure") are also skills with great demand.
    - And interestingly Apache Spark completes and is very close to cloud platforms showing 
      that of knowing how to process large datasets skills.
*/
