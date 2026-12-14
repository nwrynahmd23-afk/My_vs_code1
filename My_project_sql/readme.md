# Introduction
Focusing on the data analyst jobs in the data job market, this project explores the top-paying ⚡, in demand-skills🔥🔥, and where high skills meets with the high salary in the data analysis field.
# Background
Driven by the quest to navigate best career in the data field, focusing on the data analysis role, this project was started from deire to pinpoint top-paying and in demand skills to give an answer for those who want to start with clear path.
### The question I wanted to answer from my project using SQL were:
1. what are the  top paying jobs for the data analyst?
2. what are the top-paying job skill?
3. what are the top demanded skills in this field for data analysis?
4. what are the optimal skills to start with in learning?
# Tools I used
- SQL: is the backbone for my project allowing me to query the database and deliver some cool insights.
- postgresql: the most famous database management system.
- Microsoft visual studio code (vs code): My essential app for this project where i did most of my query.
- Git and Github: the most famous platform for every data nerd interacting with data.
# The Analysis
Every query from my project try to answer very specific questions in the data job market.
and here is the breakdown of it.
### Top paying jobs for the data analyst
I filtered the data analysis position by average yearly salary and location, focusing on the remote jobs.

```sql
SELECT
job_id,
job_location,
job_title_short,
job_title,
job_posted_date,
job_schedule_type,
salary_year_avg,
name as company_name
FROM
job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
(job_location = 'Anywhere' and
job_title_short = 'Data Analyst') and
salary_year_avg is not NULL
ORDER BY salary_year_avg DESC
limit 10
```
### Top paying job skills:
In this query I used CTEs, inner join to focus on the remote jobs for data analyst jobs (Top 10), accourding to the yearly average salary.
```sql
with top_paying_jobs as (
SELECT
job_id,
job_title_short,
salary_year_avg,
name as company_name
FROM
job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
(job_location = 'Anywhere' and
job_title_short = 'Data Analyst') and
salary_year_avg is not NULL
ORDER BY salary_year_avg DESC
limit 10
)
SELECT
top_paying_jobs.*,
skills
FROM 
top_paying_jobs
INNER JOIN  skills_job_dim on top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
salary_year_avg DESC

```
### Top demanded skills for the data analyst:
looking for the top-paying skills in data analysis means no thing without the non negotiable skills that the data analyst must start with like SQL, python and excel, in this query I focused on this.
```sql
SELECT 
skills,
count(skills_job_dim.job_id) as skill_demand_in_market
FROM 
job_postings_fact
INNER JOIN  skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst' AND
 job_location = 'Anywhere'
GROUP BY skills
ORDER BY skill_demand_in_market DESC
limit 5
```
### Optimal skills:
I used the same concepts in this query, the only difference is that I looked for both: high demand and high paying together for the data analysis at the same time.
```sql
WITH skills_demand as (
 SELECT 
skills_dim.skills,
skills_dim.skill_id,
count(skills_job_dim.job_id) as demand_count
FROM 
job_postings_fact
INNER JOIN  skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst' AND
 job_location = 'Anywhere' AND
 salary_year_avg is not null
GROUP BY
skills_dim.skills,
skills_dim.skill_id
),
average_salary as (
 SELECT 
skills_dim.skill_id,
round(avg(salary_year_avg), 0) as avg_salary
FROM 
job_postings_fact
INNER JOIN  skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst' and
job_location = 'Anywhere' 
and salary_year_avg is not null
GROUP BY skills_dim.skill_id
)

 SELECT
skills_demand.skill_id,
skills_demand.skills,
demand_count,
avg_salary
FROM
skills_demand
INNER JOIN average_salary on skills_demand.skill_id = average_salary.skill_id;
```
# What I Learned
from this adventure I learned about some of SQL power like:
- Subqueries and CTEs: the power of sql depends on make dealing with the data easier and these two features are the most important ones.
- Data aggregation:
- analytical wizards: leveled up my real world solving_puzzule skills, turning questions into actionable, insightful queries.
# Conclusion

1. **skills for the top paying jobs** :
High paying data analyst jobs require advanced proficency in SQL making it one of the most critical skill for the job seekers.
2. **Most in demanded skills**:
 SQL is also one of the most demanded skill in the data field, not for data analysts only but for data scientists and data engineerings, Which means that SQL is starting point for every data nerd.