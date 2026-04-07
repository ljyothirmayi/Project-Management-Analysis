# 📊 Project Management Analysis
---

## 📌 Project Overview

This project presents an interactive **Project Management Dashboard** developed using Power BI to analyze and monitor project performance across multiple business dimensions.

The solution provides actionable insights into **cost efficiency, benefit realization, project completion, and operational performance** across departments and regions. It enables stakeholders to gain a centralized view of project health, identify inefficiencies, and make **data-driven strategic decisions**.

---

## 🎯 Business Objectives

* Monitor project lifecycle and evaluate completion performance across phases
* Analyze **cost vs benefit** to assess profitability and return on investment (ROI)
* Identify high-performing and underperforming projects
* Track project status distribution for operational visibility
* Enable data-driven decision-making and performance optimization

---

## 📂 Dataset Description

The dataset is a **simulated real-world project management dataset** representing multiple business scenarios.

### 🔹 Key Attributes:

* Project Details: Name, Type, Description
* Organizational Data: Department, Region, Manager
* Financial Metrics: Project Cost, Project Benefit
* Performance Metrics: Status, Completion Percentage
* Lifecycle Stages: Phase (Explore → Measure)
* Time Dimensions: Year & Month

---

## 🛠️ Tools & Technologies

* **Power BI** → Dashboard development & visualization
* **SQL** → Data extraction, aggregation, and analysis
* **Excel** → Data storage and preprocessing
* **Power Query** → Data cleaning and transformation
* **DAX** → KPI calculations and measures

---

## 📊 Dashboard Pages

### 🔹 1. Executive Overview

* KPI Cards (Cost, Benefit, Net Performance)
* Project status distribution
* High-level performance metrics

### 🔹 2. Phase Analysis

* Completion rate across project phases
* Lifecycle tracking from Explore → Measure

### 🔹 3. Financial Analysis

* Cost vs Benefit comparison
* Profitability and ROI insights

### 🔹 4. Time-Based Analysis

* Year-wise project trends
* Growth and performance patterns over time

### 🔹 5. Detailed Project View

* Project-level breakdown
* Department, status, and completion tracking

---

## 📊 Key Features

* Interactive KPI dashboards
* Dynamic filtering (Year, Status, Department)
* Phase-wise performance tracking
* Cost vs Benefit analysis
* Drill-down capabilities for detailed insights

---

## 🧠 Key SQL Queries

```sql
-- Project Status Distribution
SELECT status, COUNT(*) AS total_projects
FROM projects
GROUP BY status;

-- Cost vs Benefit Analysis
SELECT 
    SUM(project_cost) AS total_cost,
    SUM(project_benefit) AS total_benefit,
    SUM(project_benefit - project_cost) AS net_profit
FROM projects;

-- Phase-wise Completion Analysis
SELECT 
    phase,
    ROUND(AVG(completion_percentage), 2) AS avg_completion
FROM projects
GROUP BY phase;

-- Year-wise Performance
SELECT 
    YEAR(start_date) AS year,
    COUNT(*) AS total_projects,
    SUM(project_benefit) AS total_benefit
FROM projects
GROUP BY YEAR(start_date);

-- Top Performing Projects
SELECT 
    project_name,
    project_benefit
FROM projects
ORDER BY project_benefit DESC
LIMIT 5;
```

---

## 📈 Key Insights

* Identified departments contributing to **maximum profitability and business value**
* Detected projects with **high cost but low returns**, indicating inefficiencies
* Observed higher completion rates in advanced project phases
* Identified workload concentration in **In-Progress projects**
* Analyzed year-wise trends for better forecasting and planning
* Highlighted underperforming projects for **risk mitigation and optimization**

---

## 📁 Folder Structure

```
Project-Management-Dashboard/
│
├── Images/                # Dashboard screenshots
├── Power BI/              # .pbix file
├── SQL/                   # SQL queries
│   └── project_analysis.sql
├── XL/                    # Dataset files
├── README.md
```

---

## 🚀 How to Use

1. Download the `.pbix` file
2. Open using **Power BI Desktop**
3. Use filters and visuals to explore insights

---

## 📌 Business Impact

This dashboard helps organizations:

* Improve **project visibility and governance**
* Optimize **cost and resource allocation**
* Enhance **decision-making efficiency**
* Identify performance gaps and improvement opportunities

---

## 👤 About Me

I am a **Data Analyst** with experience in SQL, Power BI, Excel, and Python, focused on transforming data into actionable insights.

* Skilled in data analysis, dashboard development, and KPI reporting
* Passionate about solving business problems using data
* Experienced in working with real-world and simulated datasets

---

## 🔗 Project Assets

* Power BI Dashboard (`.pbix`)
* Dataset (`.xlsx / .csv`)
* SQL Scripts (Data Analysis)

---


---

## 👤 About Me
Jyothirmayi Lakumarapu — Data Analyst | SQL · Power BI · Python · Excel · AI Tools

Data Analyst skilled in transforming raw data into actionable business insights using SQL, Power BI, and Python.
Experienced in building end-to-end analytical solutions, from data preparation to interactive dashboards and advanced DAX-driven insights.

Actively leveraging AI tools and automation to accelerate analysis, improve efficiency, and deliver scalable data solutions.

Focused on solving real-world business problems and enabling data-driven decision-making.

🔗 LinkedIn: https://www.linkedin.com/in/jyothirmayi-lakumarapu-88a96a3ab/
📧 Email: jyothirmayilakumarapu@gmail.com
