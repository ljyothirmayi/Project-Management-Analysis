-- =========================================
-- Project Management Dashboard SQL Queries
-- =========================================

-- 1. Total Projects by Status (Pipeline Analysis)
SELECT 
    status,
    COUNT(project_id) AS total_projects
FROM projects
GROUP BY status;


-- 2. Total Cost, Benefit, and Net Income (KPI Cards)
SELECT 
    SUM(project_cost) AS total_cost,
    SUM(project_benefit) AS total_benefit,
    SUM(project_benefit - project_cost) AS net_income
FROM projects;


-- 3. Average Completion Rate per Phase
SELECT 
    phase,
    ROUND(AVG(completion_percentage), 2) AS avg_completion_rate
FROM projects
GROUP BY phase
ORDER BY phase;


-- 4. Completion Analysis by Status (Gauge Metrics)
SELECT 
    status,
    ROUND(AVG(completion_percentage), 2) AS avg_completion
FROM projects
GROUP BY status;


-- 5. Projects and Benefits per Year
SELECT 
    YEAR(start_date) AS project_year,
    COUNT(project_id) AS total_projects,
    SUM(project_benefit) AS total_benefit
FROM projects
GROUP BY YEAR(start_date)
ORDER BY project_year;


-- 6. Project Summary Table
SELECT 
    project_name,
    department,
    start_date,
    end_date,
    status,
    project_benefit,
    project_cost,
    completion_percentage
FROM projects
ORDER BY start_date DESC;


-- 7. Top 5 High Benefit Projects
SELECT 
    project_name,
    project_benefit
FROM projects
ORDER BY project_benefit DESC
LIMIT 5;


-- 8. In-Progress Projects Tracking
SELECT 
    project_name,
    completion_percentage
FROM projects
WHERE status = 'In-Progress';


-- 9. Filter Example (Year + Status)
SELECT 
    *
FROM projects
WHERE YEAR(start_date) = 2024
AND status = 'Completed';