/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/



select sd.skills,median(jpf.salary_year_avg) as median_salary,count(jpf.*) 
from job_postings_fact as jpf
join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sjd.skill_id=sd.skill_id
where job_work_from_home = true 
and job_title_short='Data Engineer'
group by sd.skills
order by median_salary desc
;

/*
┌──────────────┬───────────────┬──────────────┐
│    skills    │ median_salary │ count_star() │
│   varchar    │    double     │    int64     │
├──────────────┼───────────────┼──────────────┤
│ rust         │      210000.0 │          232 │
│ sheets       │      196697.5 │           98 │
│ solidity     │      192500.0 │           45 │
│ golang       │      184000.0 │          912 │
│ terraform    │      184000.0 │         3248 │
│ next.js      │      180000.0 │           19 │
│ ggplot2      │      176250.0 │           15 │
│ spring       │      175500.0 │          364 │
│ erlang       │      172500.0 │            9 │
│ haskell      │      172500.0 │           17 │
│ ocaml        │      172500.0 │            1 │
│ neo4j        │      170000.0 │          277 │
│ gdpr         │      169615.5 │          582 │
│ zoom         │      168437.5 │          127 │
│ graphql      │      167500.0 │          445 │
│ plotly       │      162500.0 │           61 │
│ mongo        │      162250.0 │          265 │
│ centos       │      159350.0 │           31 │
│ fastapi      │      157500.0 │          204 │
│ mxnet        │      157500.0 │            5 │
│   ·          │            ·  │            · │
│   ·          │            ·  │            · │
│   ·          │            ·  │            · │
│ pascal       │          NULL │            5 │
│ couchbase    │          NULL │           26 │
│ qt           │          NULL │            3 │
│ fedora       │          NULL │            4 │
│ clickup      │          NULL │           25 │
│ openstack    │          NULL │           19 │
│ rshiny       │          NULL │            4 │
│ firestore    │          NULL │           51 │
│ ovh          │          NULL │            1 │
│ ringcentral  │          NULL │            2 │
│ chainer      │          NULL │            2 │
│ lua          │          NULL │           16 │
│ asana        │          NULL │           35 │
│ suse         │          NULL │           15 │
│ wsl          │          NULL │            1 │
│ apl          │          NULL │            1 │
│ fortran      │          NULL │            5 │
│ hugging face │          NULL │           15 │
│ delphi       │          NULL │            4 │
│ planner      │          NULL │           26 │
└──────────────┴───────────────┴──────────────┘
  231 rows (40 shown)               3 columns
*/



select sd.skills,round(median(jpf.salary_year_avg),0) as median_salary,count(jpf.*) as skillcount
from job_postings_fact as jpf
join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sjd.skill_id=sd.skill_id
where jpf.job_work_from_home = true 
and job_title_short='Data Engineer'  
group by sd.skills
having skillcount>100
order by median_salary desc
limit 25
;