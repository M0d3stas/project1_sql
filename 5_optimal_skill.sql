WITH skill_counts AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS skill_count
    FROM skills_dim
    INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
    WHERE job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id, skills_dim.skills
),
skill_avg_salaries AS (
    SELECT 
        skills_dim.skill_id,
        ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
    FROM skills_dim
    INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
    WHERE job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id
)

SELECT 
    skill_counts.skill_id,
    skill_counts.skills,
    skill_counts.skill_count,
    skill_avg_salaries.avg_salary

FROM skill_counts
INNER JOIN skill_avg_salaries ON skill_counts.skill_id = skill_avg_salaries.skill_id
ORDER BY skill_counts.skill_count DESC, skill_avg_salaries.avg_salary DESC
LIMIT 10;