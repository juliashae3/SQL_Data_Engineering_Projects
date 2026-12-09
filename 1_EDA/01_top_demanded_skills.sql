select count(sjd.skill_id), sd.skills
from job_postings_fact as jpf
join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
join skills_dim as sd
on sd.skill_id=sjd.skill_id
where jpf.job_work_from_home is true
group by sjd.skill_id
order by desc(sjd.skill_id)
limit 10;