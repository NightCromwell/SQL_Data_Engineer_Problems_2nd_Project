/*
    In this Script we will search for the most optimal skills for a Data Engineer in North America and
    with addition seeing more detailed USA and Mexico.

    We will make this by creating a new column that uses the natural logarith of the skill demand so this
    those skills with a lot of posts (SQL and Python) doesn't affect to much in tehe final result,
    because without using it we will basically filter for the skill demand (it doesn't feel very optimal)
     than ranks them.
*/

SELECT 
    skills,
    salary_year_median,
    skill_demand,
    skill_demand_ln,
    ROUND(((salary_year_median * skill_demand_ln) / 100000), 2) AS optimal_skill
FROM (
    SELECT 
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 1) AS salary_year_median,
        COUNT(jpf.*) AS skill_demand,
        ROUND(ln(COUNT(jpf.*)), 2) AS skill_demand_ln
    FROM job_postings_fact AS jpf
    LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
    LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
    AND jpf.job_country IN ('United States', 'Mexico', 'Canada')
    GROUP BY sd.skills
    HAVING skill_demand > 99
    LIMIT 15
) t ORDER BY optimal_skill DESC;

/*
    Query results:

┌────────────┬────────────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ salary_year_median │ skill_demand │ skill_demand_ln │ optimal_skill │
│  varchar   │       double       │    int64     │     double      │    double     │
├────────────┼────────────────────┼──────────────┼─────────────────┼───────────────┤
│ flow       │           133687.5 │          788 │            6.67 │          8.92 │
│ pyspark    │           135000.0 │          687 │            6.53 │          8.82 │
│ ansible    │           157500.0 │          143 │            4.96 │          7.81 │
│ c#         │           130000.0 │          386 │            5.96 │          7.75 │
│ github     │           127500.0 │          422 │            6.05 │          7.71 │
│ looker     │           138000.0 │          254 │            5.54 │          7.65 │
│ dynamodb   │           137300.0 │          212 │            5.36 │          7.36 │
│ unix       │           122087.0 │          252 │            5.53 │          6.75 │
│ html       │           135000.0 │          116 │            4.75 │          6.41 │
│ qlik       │           129500.0 │          137 │            4.92 │          6.37 │
│ t-sql      │           120000.0 │          197 │            5.28 │          6.34 │
│ gdpr       │           132750.0 │          106 │            4.66 │          6.19 │
│ ssrs       │           115000.0 │          211 │            5.35 │          6.15 │
│ confluence │           125000.0 │          130 │            4.87 │          6.09 │
│ windows    │           120000.0 │          121 │             4.8 │          5.76 │
└────────────┴────────────────────┴──────────────┴─────────────────┴───────────────┘

    Insinghts and Toughts:

    - Flow (it refers to Data Flow ETL Procesing) with 8.92 of 10 it is the best skill to learn for the 
      north american market emphasizing the importance of translating and moving data and for the rest 
      of skills big amounts of data.
    - pyspark 8.82 is also a very optimal skill to master this shows that wotking with large datasets
      is required.
    - ansible shows that Data Engineers are spected to manage infrastructure in a centralized way and 
      I argue this skill is more for seniors but aappreciated for normal (o maybe they want you to do
      a senior job for less pay) but high optimal skill to learn.

    - c#, Github and T-sql: I am very insteredted in this skills because I have been lerning from some 
      time, from diferent projects and are skills that I have a good mastering on so I feel good seeing them here.
*/

--======================================================================================================
------------------------------------------Just USA--------------------------------------

SELECT 
    skills,
    salary_year_median,
    skill_demand,
    skill_demand_ln,
    ROUND(((salary_year_median * skill_demand_ln) / 100000), 2) AS optimal_skill
FROM (
    SELECT 
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 1) AS salary_year_median,
        COUNT(jpf.*) AS skill_demand,
        ROUND(ln(COUNT(jpf.*)), 2) AS skill_demand_ln
    FROM job_postings_fact AS jpf
    LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
    LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
    AND jpf.job_country IN ('United States')
    GROUP BY sd.skills
    HAVING skill_demand > 99
    LIMIT 15
) t ORDER BY optimal_skill DESC;

/*
    Query results:

 ────────────┬────────────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ salary_year_median │ skill_demand │ skill_demand_ln │ optimal_skill │
│  varchar   │       double       │    int64     │     double      │    double     │
├────────────┼────────────────────┼──────────────┼─────────────────┼───────────────┤
│ redshift   │           138100.0 │         1348 │            7.21 │          9.96 │
│ flow       │           135000.0 │          757 │            6.63 │          8.95 │
│ sql server │           124500.0 │          891 │            6.79 │          8.45 │
│ bigquery   │           135000.0 │          509 │            6.23 │          8.41 │
│ ansible    │           157500.0 │          140 │            4.94 │          7.78 │
│ c#         │           130000.0 │          371 │            5.92 │           7.7 │
│ github     │           127750.0 │          398 │            5.99 │          7.65 │
│ looker     │           138000.0 │          239 │            5.48 │          7.56 │
│ dynamodb   │           137300.0 │          208 │            5.34 │          7.33 │
│ qlik       │           129500.0 │          133 │            4.89 │          6.33 │
│ t-sql      │           120000.0 │          191 │            5.25 │           6.3 │
│ gdpr       │           133000.0 │          104 │            4.64 │          6.17 │
│ confluence │           128500.0 │          117 │            4.76 │          6.12 │
│ ssrs       │           115000.0 │          203 │            5.31 │          6.11 │
│ windows    │           120000.0 │          112 │            4.72 │          5.66 │
└────────────┴────────────────────┴──────────────┴─────────────────┴───────────────┘


    - We can some differences when just looking for USA

    - redshift and bigquery which are cloud platforms Amazon and Google respectively show than
      in the USA knowing to use cloud platforms for gib amount of data is a very good skill to learn
      redshift even becomes the best skill with a puntuation of 9.96. and bigquery enters the top 4.

    - sql server becomes number 3 and I am happy because I have been learning it from time now being 
      a good way to manage your databases.
*/

--=================================================================================================
--------------------------------------------Just Mexico------------------------------------------

SELECT 
    skills,
    salary_year_median,
    skill_demand,
    skill_demand_ln,
    ROUND(((salary_year_median * skill_demand_ln) / 100000), 2) AS optimal_skill
FROM (
    SELECT 
        sd.skills,
        ROUND(MEDIAN(jpf.salary_year_avg), 1) AS salary_year_median,
        COUNT(jpf.*) AS skill_demand,
        ROUND(ln(COUNT(jpf.*)), 2) AS skill_demand_ln
    FROM job_postings_fact AS jpf
    LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
    LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short IN ('Data Engineer') AND salary_year_avg IS NOT NULL 
    AND jpf.job_country IN ('Mexico')
    GROUP BY sd.skills
    HAVING skill_demand > 4
    LIMIT 15
) t ORDER BY optimal_skill DESC;

/*
    query results:

┌───────────┬────────────────────┬──────────────┬─────────────────┬───────────────┐
│  skills   │ salary_year_median │ skill_demand │ skill_demand_ln │ optimal_skill │
│  varchar  │       double       │    int64     │     double      │    double     │
├───────────┼────────────────────┼──────────────┼─────────────────┼───────────────┤
│ python    │           147500.0 │           24 │            3.18 │          4.69 │
│ sql       │           143250.0 │           23 │            3.14 │           4.5 │
│ aws       │           143250.0 │           13 │            2.56 │          3.67 │
│ spark     │           147500.0 │           12 │            2.48 │          3.66 │
│ azure     │           147500.0 │           11 │             2.4 │          3.54 │
│ gcp       │           140870.5 │           10 │             2.3 │          3.24 │
│ java      │           147500.0 │            8 │            2.08 │          3.07 │
│ snowflake │           147500.0 │            7 │            1.95 │          2.88 │
│ git       │           133500.0 │            7 │            1.95 │           2.6 │
│ bash      │           160000.0 │            5 │            1.61 │          2.58 │
│ scala     │           134241.0 │            5 │            1.61 │          2.16 │
│ airflow   │            96773.0 │            5 │            1.61 │          1.56 │
│ docker    │            96773.0 │            5 │            1.61 │          1.56 │
└───────────┴────────────────────┴──────────────┴─────────────────┴───────────────┘

    As espected for mexico the basics are the best in Mexico the basics are the best, probably because
    of the lack of qualified personal that makes this skills the best.
*/

/*
    My Final Conclutions:
        
        As a mexican I should focus in becoming reliable with the basics SQL, Python and know aws and 
        spark so i can have a job with good pay, but in order to do the "next step" I should trying 
        to get a job in the USA.

        I already know english(B2) and I should improve even more with my sql server and T-SQL which 
        are connected are very valuable skills also trying to know how to complement it with my 
        knolwedge of guthub and c# are a good path, and I should learn Data clouds service like
        RedShift or bigquery and the skills to manage pyspark and improve my data flow skills.

        So maybe in the future with the Data that I query and analyse I would be able to work 
        in the USA or maybe for an Amecian company while living in Mexico. 
*/