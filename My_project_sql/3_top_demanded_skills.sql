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
