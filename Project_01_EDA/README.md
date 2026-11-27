# Exploratory Data Analysis with SQL: Job Market Analysis

In this SQL project we analyse the Data Engineer job Market in North America in general and we look in the United States and in Mexico in a more specifict way.

This project help me demostrasted my ability to **write production-quality analytical SQL, desing efficent queries, shows insinghts and give anwers.**

![Data Warehouse diagram](../Resources/ProjectDiagram.drawio.svg)

## Executive Sumary

- ✅ **Project Scope:** Built **3 Analytical queries** gives insinghts about the Data Engineer Market. 

- 🖋 **Data Modeling:** We use **multi table joins** across fact and dimention tables, also use **subqueries and operations** to extract insights.

- 🧿 **Analytics:** We applied **aggregations, filtering and sortings** to find skills by **demand , salary and optimal value.**

- 📈 **Outcomes:** We delivered **interesting insinghts** on the dominance of SQL and Python, also cloud skills and salary, and the difference in Mexico and USA.

Where to review this summary:

1. [01_Top_Demanded_Skills.sql](01_Top_Demanded_Skills.sql) - demand analysis using table joins.

2. [02_Top_Paying_Skills.sql](02_Top_Paying_Skills.sql) - salary analysis using aggregations.

3. [03_Optimal_Skills.sql](03_optimal_skills.sql) - aggregations using demand and salary and subquery to get new optimal column.

## Problem & Context

Job Market Analyst, Carrer Analyst, etc need information like:

- **Knowing Demant** *What skills have the biggest demand for Data Engineers.*

- **Paid Knowledge** *What skills are better paid in the market.*

- **Best Trade-Off** *Knowing the optimal skills in the market by considering skill demand and how much that skills paid.*

So in order to give answers we use the following **Data Warehouse** built using a star schema desing.

![Data Warehouse Im](../Resources/Data_Warehouse.png)

## Tech Stack

### **We realized this work using:**

- 🦆 **Query Engine:** Duckdb for OLAP-style analytical queries.

- **Language:** SQL.

- 🔩 **Development:** VS Code for SQL editing and readme and Terminal and Bash for Duckdb CLI.

- **Version Control** Git and GitHub for versioned SQL scripts.

## Analysis Overview

### Query Structure 

1. [01_Top_Demanded_Skills.sql](01_Top_Demanded_Skills.sql) - We Identified the **Top 10 most demanded skills** in North America and also more specific in the United States and in Mexico.

2. [02_Top_Paying_Skills.sql](02_Top_Paying_Skills.sql) - We Identified the **Top 15 paying skills** in North America, United States and Mexico.

3. [03_Optimal_Skills.sql](03_optimal_skills.sql) - We Identified the **Most Optimal Skills** for Data Engineers in North America, United States and Mexico.

### Key Insights 

- 📢 **Core Skills:** We discover that SQL and Python appear more than **90,000** times being the core of Data Engineering.

- ☁️ **Cloud Platforms** are also very valueble for Data Engineers having very high demand.

- 💰 **Money** Though Some SQL and Python are big in demand **this is not equal to the best paying skills** having other like Kafka and airflow as the highest paid but **best paying skills doesnt have that much demand except in Mexico.**

- 👍🏽 **Optimal Skills** We discover that skills like **Data Flow, PySpark, ansible** are  the best to learn.

- ☺️ **My Opinion** I was really happy seeing skills like **C#, GitHub, Terminal, SQL server, T-SQL and bash** being near the top because I have being learning them for a time, and knowing than in Mexico just having good basics like **SQL, Python, AWS and ApacheSpark** is probably enough for a job.

## Skills Demostrated

### SQL Skills: 

#### Query Desing and Optimitation:

- **Subqueries** Using Subqueries `SELECT FROM (SELECT FROM)t` to have a more optimal and easy to read query. 

- **Complex Joins:** Multi-Table Left Joins `LEFT JOIN`, from tables `job_postings_fact`, `skills_job_dim`, `skills_dim`.

- **Aggregations:** `COUNT()`, `MEDIAN()`, `ROUND()` in the `GROUP BY ` for more wanted analysis.

- **Filtering:** using `WHERE`, `HAVING` and `IS NOT NULL` to filter unwanted data.

- **Sorting and Limiting:** `ORDER BY`, `DESC` and `LIMIT` to know the wanted results and left out rest of results.

### Other Skills:

- **English:** showing my ablities to wotk with it in the code and use in general.

- **duckcb:** to being able to acess and get response from the database.

- **VSCode:** to edit code, and manage git and github.

- **Git / Github:** to get a version control and share my work.