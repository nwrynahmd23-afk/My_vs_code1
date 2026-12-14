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
