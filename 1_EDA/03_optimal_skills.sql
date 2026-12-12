/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

--for choosing optimizing skills, we must compare not only demand count but also salary rewarding
--what about a high salary skils but extremely low job demand or
--high job demand with low salary 
--they have AND condition. if one is zero, the result will be zero.
--so salary*demand
--we use LN function that is used to reduce scale with same result

select sd.skills,
       round(median(jpf.salary_year_avg),1) as median_salary,
       count(jpf.*) as skillcount,
       round(LN(count(jpf.*)),1) as scaled_demandskill,
       round(scaled_demandskill*median_salary/1000000,2) as optimallevel
from job_postings_fact as jpf
join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sjd.skill_id=sd.skill_id
where jpf.job_work_from_home = true 
and job_title_short='Data Engineer'  
and jpf.salary_year_avg is not null
group by sd.skills
having skillcount>=100
order by optimallevel desc
limit 25
;

/*
┌────────────┬───────────────┬────────────┬────────────────────┬──────────────┐
│   skills   │ median_salary │ skillcount │ scaled_demandskill │ optimallevel │
│  varchar   │    double     │   int64    │       double       │    double    │
├────────────┼───────────────┼────────────┼────────────────────┼──────────────┤
│ terraform  │      184000.0 │        193 │                5.3 │         0.98 │
│ python     │      135000.0 │       1133 │                7.0 │         0.94 │
│ aws        │      137320.3 │        783 │                6.7 │         0.92 │
│ sql        │      130000.0 │       1128 │                7.0 │         0.91 │
│ airflow    │      150000.0 │        386 │                6.0 │          0.9 │
│ spark      │      140000.0 │        503 │                6.2 │         0.87 │
│ kafka      │      145000.0 │        292 │                5.7 │         0.83 │
│ snowflake  │      135500.0 │        438 │                6.1 │         0.83 │
│ azure      │      128000.0 │        475 │                6.2 │         0.79 │
│ java       │      135000.0 │        303 │                5.7 │         0.77 │
│ scala      │      137290.5 │        247 │                5.5 │         0.76 │
│ kubernetes │      150500.0 │        147 │                5.0 │         0.75 │
│ databricks │      132750.0 │        266 │                5.6 │         0.74 │
│ git        │      140000.0 │        208 │                5.3 │         0.74 │
│ redshift   │      130000.0 │        274 │                5.6 │         0.73 │
│ gcp        │      136000.0 │        196 │                5.3 │         0.72 │
│ hadoop     │      135000.0 │        198 │                5.3 │         0.72 │
│ nosql      │      134415.0 │        193 │                5.3 │         0.71 │
│ pyspark    │      140000.0 │        152 │                5.0 │          0.7 │
│ docker     │      135000.0 │        144 │                5.0 │         0.68 │
│ mongodb    │      135750.0 │        136 │                4.9 │         0.67 │
│ r          │      134775.0 │        133 │                4.9 │         0.66 │
│ go         │      140000.0 │        113 │                4.7 │         0.66 │
│ github     │      135000.0 │        127 │                4.8 │         0.65 │
│ bigquery   │      135000.0 │        123 │                4.8 │         0.65 │
└────────────┴───────────────┴────────────┴────────────────────┴──────────────┘

*/