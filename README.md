# Project Management Analysis | SQL Server + Power BI

In this project I analysed a simulated dataset of 99 business projects (2021 to 2025) using SQL Server and Power BI, to see where the money goes and how projects are progressing.

![Dashboard](Power%20BI/Dashboard.png)

## What I wanted to find out

1. How much do the projects cost, and what benefit do they bring?
2. How many are completed, in progress, on hold or cancelled?
3. Which departments give the best return?
4. How does completion differ between phases?

## What I found

| Area | Finding |
|---|---|
| Overall | $411.5M cost, $874.0M expected benefit, $462.5M net |
| Status | Only **30 of 99 projects are completed**; 27 are cancelled, 25 in progress and 17 on hold |
| Cancelled work | Cancelled projects account for $116.8M of cost and $239.4M of expected benefit |
| Completed work | Completed projects: $126.9M cost, $265.8M benefit |
| Departments | Warehouse has the best return (127%), Admin & BI the lowest (96%) |
| Phases | Average completion is highest in Plan (91.8%) and lowest in Implement (83.4%) |

## What I would suggest

1. **Find out why 27% of projects are cancelled**, many of them late (81% complete on average).
2. **Review the 17 projects on hold** and restart or close them.
3. **Report expected and achieved benefit separately**, so cancelled projects are not counted as gains.

The benefit figures are estimates in the data. It does not record the benefit actually achieved or why projects were cancelled.

## Dashboard

Built in Power BI: [`Power BI/ProjectManagementDashboard.pbix`](Power%20BI/ProjectManagementDashboard.pbix).

### Things I still need to fix

If the dashboard and the SQL results differ, go by the SQL results.

- The Process Improvement and Income Generation cards show $219.25M, which is the Working Capital total. They should be $222.2M and $237.9M.
- The Cost Reduction card shows $110.28M; the total in the data is $194.6M.
- "Project Benefits Per Year" shows project counts, not benefit amounts.
- "Overall Completion" shows 16.59, which is not a completion percentage.
- Completion by phase in the screenshot (85% to 94%) does not match the full data (83% to 92%).

## Key SQL Queries

```sql
-- Projects and completion by status
SELECT status, COUNT(*) AS total_projects,
       CAST(AVG(1.0 * completion_percentage) AS decimal(5, 1)) AS avg_completion
FROM dbo.projects
GROUP BY status
ORDER BY total_projects DESC;

-- Return by department
SELECT department,
       CAST(100 * SUM(project_benefit - project_cost) / SUM(project_cost) AS decimal(6, 1)) AS roi_pct
FROM dbo.projects
GROUP BY department
ORDER BY roi_pct DESC;
```

All queries are in [`SQL/project_analysis.sql`](SQL/project_analysis.sql).

## How to Run

You need Git, SQL Server (the free Express edition works) and Power BI Desktop. Type these in PowerShell, one at a time.

**Step 1: Download the project**

```powershell
git clone https://github.com/jyothirmayiL-insights/Project-Management-Analysis.git C:\Users\Public\Project-Management-Analysis
cd C:\Users\Public\Project-Management-Analysis
```

**Step 2: Create the database** (first time only)

```powershell
sqlcmd -S .\SQLEXPRESS -E -C -Q "CREATE DATABASE ProjectManagement"
```

**Step 3: Load the data**

```powershell
$env:DataPath = "$PWD\XL"
sqlcmd -S .\SQLEXPRESS -E -C -d ProjectManagement -b -i SQL\01_load.sql
```

No message means it worked.

**Step 4: See the results**

```powershell
sqlcmd -S .\SQLEXPRESS -E -C -d ProjectManagement -W -i SQL\project_analysis.sql
```

**Step 5: Open the dashboard:** double-click `Power BI\ProjectManagementDashboard.pbix`.

## Project Structure

```
Project-Management-Analysis/
├── Images/                 dashboard image
├── Power BI/               dashboard file and screenshot
├── SQL/
│   ├── 01_load.sql         table and data loading
│   └── project_analysis.sql
├── XL/                     dataset (CSV)
└── README.md
```

## Tools

SQL Server (T-SQL), Power BI (Power Query, DAX), Excel/CSV.

---

## About Me

I'm Jyothirmayi Lakumarapu, a data analyst. I work with SQL, Power BI, Python and Excel, and I like using data to answer practical business questions.

LinkedIn: https://www.linkedin.com/in/jyothirmayi-lakumarapu-88a96a3ab/  
Email: jyothirmayilakumarapu@gmail.com
