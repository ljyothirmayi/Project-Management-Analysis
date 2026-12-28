/* Project analysis queries. Run 01_load.sql first. */

-- 1. Overall totals
SELECT COUNT(*) AS total_projects,
       SUM(project_cost) AS total_cost,
       SUM(project_benefit) AS total_benefit,
       SUM(project_benefit - project_cost) AS net_benefit
FROM dbo.projects;

-- 2. Projects, money and completion by status
SELECT status,
       COUNT(*) AS total_projects,
       SUM(project_cost) AS total_cost,
       SUM(project_benefit) AS total_benefit,
       CAST(AVG(1.0 * completion_percentage) AS decimal(5, 1)) AS avg_completion
FROM dbo.projects
GROUP BY status
ORDER BY total_projects DESC;

-- 3. Average completion by phase
SELECT phase,
       COUNT(*) AS total_projects,
       CAST(AVG(1.0 * completion_percentage) AS decimal(5, 1)) AS avg_completion
FROM dbo.projects
GROUP BY phase
ORDER BY phase;

-- 4. Return by department
SELECT department,
       COUNT(*) AS total_projects,
       SUM(project_benefit - project_cost) AS net_benefit,
       CAST(100 * SUM(project_benefit - project_cost) / SUM(project_cost) AS decimal(6, 1)) AS roi_pct
FROM dbo.projects
GROUP BY department
ORDER BY roi_pct DESC;

-- 5. Benefit by project type
SELECT project_type,
       COUNT(*) AS total_projects,
       SUM(project_benefit) AS total_benefit
FROM dbo.projects
GROUP BY project_type
ORDER BY total_benefit DESC;

-- 6. Projects and benefit by start year
SELECT YEAR(start_date) AS start_year,
       COUNT(*) AS total_projects,
       SUM(project_benefit) AS total_benefit
FROM dbo.projects
GROUP BY YEAR(start_date)
ORDER BY start_year;

-- 7. Top 5 projects by benefit
SELECT TOP (5) project_name, department, status, project_benefit
FROM dbo.projects
ORDER BY project_benefit DESC;

-- 8. In-progress projects, least complete first
SELECT project_name, project_manager, completion_percentage
FROM dbo.projects
WHERE status = 'In - Progress'
ORDER BY completion_percentage;
