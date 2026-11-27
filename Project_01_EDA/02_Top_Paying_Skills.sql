/*
    In this Query we will see the top paying skills for data engineers with focus in 
    North America, United States and Mexico.

    For this we will calculate the Median salary of each skill
    and also show the frequency of those skills to also identify demand of the skill.

    We will use Median() instead of Avg() so the highest salaries will not disroup the metric to much
    and have a result close to the real world.

*/

SELECT 
    sd.skills,
    MEDIAN(jpf.salary_year_avg) AS salary_year_meadian,
    COUNT(jpf.*) AS skill_demand
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
AND jpf.job_country IN ('United States', 'Mexico', 'Canada')
GROUP BY sd.skills
HAVING skill_demand > 999
ORDER BY salary_year_meadian DESC
LIMIT 15;

/*
--Quaery result:
┌────────────┬─────────────────────┬──────────────┐
│   skills   │ salary_year_meadian │ skill_demand │
│  varchar   │       double        │    int64     │
├────────────┼─────────────────────┼──────────────┤
│ kafka      │            147525.0 │         1553 │
│ airflow    │            146000.0 │         1219 │
│ hadoop     │            140000.0 │         1473 │
│ scala      │            140000.0 │         1520 │
│ spark      │            140000.0 │         2645 │
│ redshift   │            138100.0 │         1396 │
│ java       │            137500.0 │         1859 │
│ aws        │            136500.0 │         3427 │
│ nosql      │            135519.0 │         1255 │
│ snowflake  │            135300.0 │         2017 │
│ python     │            135000.0 │         5431 │
│ databricks │            132500.0 │         1431 │
│ azure      │            130000.0 │         2837 │
│ sql        │            128020.0 │         5517 │
│ tableau    │            124400.0 │         1102 │
└────────────┴─────────────────────┴──────────────┘

--==============================================
    Opinions of results: 
        We make the skill demand to only take damand that was realistic, because without it there it was
        a lot of skills but very niche with less that 100.

        And we see that sql and python tough the most demanded skills they have not the highest salary,
        but they are not so far (less than $20,000) in salary.

        Also seeing a lot of big data managments being in the top showing how impostant it is.

        And resalting spark and AWS by having almost the double or triple in demand and not being far
        away form the leaders (less than $10.000).
--
*/
--=====================================================================================================
----------------------------Just United States-----------------------------------
SELECT 
    sd.skills,
    MEDIAN(jpf.salary_year_avg) AS salary_year_meadian,
    COUNT(jpf.*) AS skill_demand
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
AND jpf.job_country IN ('United States')
GROUP BY sd.skills
HAVING skill_demand > 999
ORDER BY salary_year_meadian DESC
LIMIT 15;

/*
--Query results:
┌────────────┬─────────────────────┬──────────────┐
│   skills   │ salary_year_meadian │ skill_demand │
│  varchar   │       double        │    int64     │
├────────────┼─────────────────────┼──────────────┤
│ kafka      │            150000.0 │         1492 │
│ airflow    │            147500.0 │         1159 │
│ scala      │            140500.0 │         1473 │
│ hadoop     │            140000.0 │         1419 │
│ spark      │            140000.0 │         2544 │
│ java       │            138100.0 │         1789 │
│ redshift   │            138100.0 │         1348 │
│ nosql      │            137500.0 │         1211 │
│ aws        │            137500.0 │         3292 │
│ snowflake  │            136000.0 │         1943 │
│ python     │            135000.0 │         5238 │
│ databricks │            133400.0 │         1383 │
│ azure      │            130000.0 │         2738 │
│ sql        │           129999.75 │         5324 │
│ tableau    │            124620.0 │         1068 │
└────────────┴─────────────────────┴──────────────┘


    Opinions:
        We see than in the US is the mayor market and the last table was basically USA market driven
        seeing the same path but with higher salaries for the skills
*/

--==========================================================================
-------------------------------Just Mexico----------------------------------

SELECT 
    sd.skills,
    MEDIAN(jpf.salary_year_avg) AS salary_year_meadian,
    COUNT(jpf.*) AS skill_demand
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
AND jpf.job_country IN ('Mexico')
GROUP BY sd.skills
HAVING skill_demand > 4
ORDER BY salary_year_meadian DESC
LIMIT 15;

/*
--Query results:

┌───────────┬─────────────────────┬──────────────┐
│  skills   │ salary_year_meadian │ skill_demand │
│  varchar  │       double        │    int64     │
├───────────┼─────────────────────┼──────────────┤
│ bash      │            160000.0 │            5 │
│ python    │            147500.0 │           24 │
│ java      │            147500.0 │            8 │
│ azure     │            147500.0 │           11 │
│ snowflake │            147500.0 │            7 │
│ spark     │            147500.0 │           12 │
│ aws       │            143250.0 │           13 │
│ sql       │            143250.0 │           23 │
│ gcp       │            140870.5 │           10 │
│ scala     │            134241.0 │            5 │
│ git       │            133500.0 │            7 │
│ docker    │             96773.0 │            5 │
│ airflow   │             96773.0 │            5 │
└───────────┴─────────────────────┴──────────────┘

    Opinions:
        - First the query recieve some changes because in mexico tough theres is demand, the companies does not
          put the skills in the description so we reduce the skill demand in the HAVING to better results.
        
        - And in Mexico interestenly sql and python are (if the salary in the database is correct) even
          more valuable in Mexico than in the US. 
          But not only than almost every skill has more value, and I think is because of the lack of 
          Data Engineer and the scarsity of people with these skills in Mexico. 
*/