/*select count(sjd.skill_id), sd.skills
from job_postings_fact as jpf
join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sd.skill_id=sjd.skill_id
where jpf.job_work_from_home is true
group by sjd.skill_id
order by desc(sjd.skill_id)
limit 10;*/


SELECT
    COUNT(sjd.skill_id) AS demand_count,
    --sd.skills
FROM job_postings_fact AS jpf
JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
WHERE jpf.job_work_from_home IS TRUE
GROUP BY
    sd.skill_id,
   --sd.skills --if sd.skills is included error will be occoured. because sd.skills is selected to show .
ORDER BY
    demand_count DESC
LIMIT 10;


/*
Question: What are the most in-demand skills for data engineers?
-Identify the top 10 in-demand skills for data engineers
-Focus for remote job postings 
-Why? Retrieves the top 10 skills with the highest demand in the remote job market, 
provoiding insights into the most valuable skills for data engineers seeking remote work
*/

select sd.skills,count(sjd.*) as demand_count 
from job_postings_fact as jpf
join skills_job_dim as sjd 
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sjd.skill_id=sd.skill_id
where jpf.job_work_from_home = true
and sd.skills='Data Engineer'
group by sd.skills
order by demand_count desc
limit 10;

/*
┌─────────┬──────────────┐
│ skills  │ demand_count │
│ varchar │    int64     │
└─────────┴──────────────┘
          0 rows      
*/

select sd.skills,count(sjd.*) as demand_count --count(jpf.*) is also the same
from job_postings_fact as jpf
join skills_job_dim as sjd 
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sjd.skill_id=sd.skill_id
where jpf.job_work_from_home = true
and jpf.job_title_short='Data Engineer'
group by sd.skills
order by demand_count desc
limit 10;

/*
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
*/