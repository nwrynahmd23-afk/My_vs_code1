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
