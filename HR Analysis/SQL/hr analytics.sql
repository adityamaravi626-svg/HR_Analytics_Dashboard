USE hr_analytics_db;

SELECT COUNT(*) AS total_employees
FROM hr_analytics;

SELECT * FROM hr_analytics
LIMIT 10;

DESCRIBE hr_analytics;

SELECT COUNT(*) AS Active_employees
FROM hr_analytics
WHERE employeestatus = "Active";

SELECT gendercode, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY gendercode
ORDER BY total_employees DESC;

SELECT departmenttype, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY departmenttype
ORDER BY total_employees DESC;

SELECT division, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY division
ORDER BY total_employees DESC;

SELECT state, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY state
ORDER BY total_employees DESC;

SELECT maritaldesc, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY maritaldesc
ORDER BY total_employees DESC;

SELECT employeetype, COUNT(*) AS total_employees
FROM hr_analytics
GROUP BY employeetype
ORDER BY total_employees DESC;

SELECT ROUND(AVG(current_employee_rating),2) AS Average_rating
FROM hr_analytics;

SELECT ROUND(AVG(engagement_score),2) AS Average_rating
FROM hr_analytics;
SELECT ROUND(AVG(satisfaction_score),2) AS Average_rating
FROM hr_analytics;
SELECT ROUND(AVG(work_life_balance_score),2) AS Average_rating
FROM hr_analytics;
SELECT performance_score, COUNT(*) AS employees
FROM hr_analytics
GROUP BY performance_score
ORDER BY employees DESC;

SELECT training_program_name, COUNT(*) AS employees
FROM hr_analytics
GROUP BY training_program_name
ORDER BY employees DESC;

SELECT training_outcome, COUNT(*) AS employees
FROM hr_analytics
GROUP BY training_outcome
ORDER BY employees DESC;

SELECT
    departmenttype,
    ROUND(AVG(current_employee_rating),2) AS Average_Rating
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Average_Rating DESC;

SELECT
    departmenttype,
    ROUND(AVG(engagement_score),2) AS Average_engagement
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Average_engagement DESC;

SELECT
    departmenttype,
    ROUND(AVG(satisfaction_score ),2) AS Average_satisfaction
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Average_satisfaction DESC;

SELECT
    departmenttype,
    ROUND(AVG(work_life_balance_score),2) AS Average_work_life_balance
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Average_work_life_balance DESC;

SELECT
    departmenttype,
    ROUND(AVG(training_cost),2) AS Average_Training_Cost
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Average_Training_Cost DESC;

SELECT
    departmenttype,
    ROUND(SUM(training_cost),2) AS Total_Training_Cost
FROM hr_analytics
GROUP BY departmenttype
ORDER BY Total_Training_Cost DESC;

SELECT
    training_outcome,
    COUNT(*) AS Total_Employees
FROM hr_analytics
GROUP BY training_outcome
ORDER BY Total_Employees DESC;

SELECT
    gendercode,
    ROUND(AVG(current_employee_rating),2) AS Average_Rating
FROM hr_analytics
GROUP BY gendercode;

SELECT
    training_program_name,
    COUNT(*) AS Employees
FROM hr_analytics
GROUP BY training_program_name
ORDER BY Employees DESC
LIMIT 10;

SELECT
    training_program_name,
    ROUND(AVG(training_durationdays),2) AS Average_Duration
FROM hr_analytics
GROUP BY training_program_name
ORDER BY Average_Duration DESC;

SELECT
    businessunit,
    COUNT(*) AS Employees
FROM hr_analytics
GROUP BY businessunit
ORDER BY Employees DESC;

SELECT
    terminationtype,
    COUNT(*) AS Employees
FROM hr_analytics
GROUP BY terminationtype
ORDER BY Employees DESC;

SELECT
    division,
    ROUND(AVG(current_employee_rating),2) AS Average_Rating
FROM hr_analytics
GROUP BY division
ORDER BY Average_Rating DESC;

SELECT departmenttype,
ROUND(AVG(current_employee_rating),2) AS Average_Rating,
RANK() OVER(
ORDER BY AVG(current_employee_rating) DESC
)AS Department_Rank
FROM hr_analytics
GROUP BY departmenttype;

SELECT
    training_program_name,
    COUNT(*) AS Employees,
    DENSE_RANK() OVER(
        ORDER BY COUNT(*) DESC
    ) AS Training_Rank
FROM hr_analytics
GROUP BY training_program_name;

WITH DepartmentPerformance AS
(
SELECT
departmenttype,
AVG(current_employee_rating) AS Average_Rating

FROM hr_analytics

GROUP BY departmenttype
)

SELECT *

FROM DepartmentPerformance

ORDER BY Average_Rating DESC;

SELECT
employee_id,

current_employee_rating,

CASE

WHEN current_employee_rating>=4
THEN 'Excellent'

WHEN current_employee_rating>=3
THEN 'Good'

ELSE 'Needs Improvement'

END AS Performance_Category

FROM hr_analytics;

CREATE VIEW High_Performing_Employees AS

SELECT *

FROM hr_analytics

WHERE current_employee_rating>=4;

SELECT *
FROM High_Performing_Employees;

SELECT

departmenttype,

COUNT(*) AS Total_Employees,

ROUND(AVG(current_employee_rating),2) AS Avg_Rating,

ROUND(AVG(engagement_score),2) AS Avg_Engagement,

ROUND(AVG(satisfaction_score),2) AS Avg_Satisfaction,

ROUND(AVG(work_life_balance_score),2) AS Avg_Work_Life_Balance

FROM hr_analytics

GROUP BY departmenttype

ORDER BY Avg_Rating DESC;
