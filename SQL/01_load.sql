/* 01_load.sql: create the projects table and load the CSV (SQL Server 2017+).
   Set $env:DataPath to the full path of the XL folder before running.
   Safe to re-run: it drops and rebuilds the table. */
SET NOCOUNT ON;
SET XACT_ABORT ON;

DROP TABLE IF EXISTS dbo.projects;
DROP TABLE IF EXISTS #raw;

/* 1. Load everything as text first, so bad formats don't stop the import */
CREATE TABLE #raw (
    project_name nvarchar(200), project_description nvarchar(max), project_type nvarchar(100),
    project_manager nvarchar(100), region nvarchar(50), department nvarchar(100),
    project_cost nvarchar(50), project_benefit nvarchar(50), complexity nvarchar(20),
    status nvarchar(30), completion nvarchar(10), phase nvarchar(50),
    [year] nvarchar(10), [month] nvarchar(10), start_date nvarchar(20), end_date nvarchar(20)
);

BULK INSERT #raw FROM '$(DataPath)\Project Management Dataset.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001');

/* 2. Typed table. Costs look like "36,48,615.00", dates are mm-dd-yyyy. */
CREATE TABLE dbo.projects (
    project_id            int IDENTITY   NOT NULL PRIMARY KEY,
    project_name          nvarchar(200)  NOT NULL,
    project_type          nvarchar(100)  NOT NULL,
    project_manager       nvarchar(100)  NOT NULL,
    region                nvarchar(50)   NOT NULL,
    department            nvarchar(100)  NOT NULL,
    project_cost          decimal(14, 2) NOT NULL,
    project_benefit       decimal(14, 2) NOT NULL,
    complexity            nvarchar(20)   NOT NULL,
    status                nvarchar(30)   NOT NULL,
    completion_percentage int            NOT NULL CHECK (completion_percentage BETWEEN 0 AND 100),
    phase                 nvarchar(50)   NOT NULL,
    start_date            date           NOT NULL,
    end_date              date           NOT NULL,
    CHECK (end_date >= start_date)
);

INSERT INTO dbo.projects (project_name, project_type, project_manager, region, department,
    project_cost, project_benefit, complexity, status, completion_percentage, phase, start_date, end_date)
SELECT TRIM(project_name), TRIM(project_type), TRIM(project_manager), TRIM(region), TRIM(department),
       CONVERT(decimal(14, 2), REPLACE(project_cost, ',', '')),
       CONVERT(decimal(14, 2), REPLACE(project_benefit, ',', '')),
       TRIM(complexity), TRIM(status),
       CONVERT(int, REPLACE(completion, '%', '')),
       TRIM(phase),
       CONVERT(date, start_date, 110),
       CONVERT(date, end_date, 110)
FROM #raw
WHERE NULLIF(TRIM(project_name), '') IS NOT NULL;
