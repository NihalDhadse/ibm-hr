use ibm_hr;
SELECT * FROM employee LIMIT 10;

-- Attrition Rate by Gender & Department
SELECT Department, Gender,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate
FROM Employee
GROUP BY Department, Gender
ORDER BY Department, attrition_rate DESC;

-- Top 5 Job Roles with Highest Average Attrition Age
SELECT JobRole, AVG(Age) AS avg_age
FROM Employee
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY avg_age DESC
LIMIT 5;

-- Correlation Check: Income vs YearsAtCompany
SELECT YearsAtCompany, AVG(MonthlyIncome) AS avg_income
FROM Employee
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

-- . Employees With High Income but Low Satisfaction
SELECT EmployeeNumber, JobRole, MonthlyIncome, JobSatisfaction
FROM Employee
WHERE MonthlyIncome > 10000 AND JobSatisfaction <= 2
ORDER BY MonthlyIncome DESC;

-- Department With Highest Overtime Attrition Rate
SELECT Department,
       SUM(CASE WHEN Attrition='Yes' AND OverTime='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS overtime_attrition_rate
FROM Employee
GROUP BY Department
ORDER BY overtime_attrition_rate DESC;

-- Most Loyal Employees (Long Tenure, Low Promotions)
SELECT EmployeeNumber, JobRole, YearsAtCompany, YearsSinceLastPromotion
FROM Employee
WHERE YearsAtCompany > 10 AND YearsSinceLastPromotion = 0
ORDER BY YearsAtCompany DESC;

-- Attrition by Education Field
SELECT EducationField, COUNT(*) AS attrition_count
FROM Employee
WHERE Attrition = 'Yes'
GROUP BY EducationField
ORDER BY attrition_count DESC;

-- Employees Likely Burned Out (High Years at Company + Low WorkLifeBalance)
SELECT EmployeeNumber, JobRole, YearsAtCompany, WorkLifeBalance
FROM Employee
WHERE YearsAtCompany > 10 AND WorkLifeBalance <= 2
ORDER BY YearsAtCompany DESC;

-- Average Satisfaction Scores by Job Role
SELECT JobRole,
       AVG(JobSatisfaction) AS avg_job_satisfaction,
       AVG(EnvironmentSatisfaction) AS avg_env_satisfaction,
       AVG(RelationshipSatisfaction) AS avg_rel_satisfaction
FROM Employee
GROUP BY JobRole
ORDER BY avg_job_satisfaction ASC;


-- Employees Most Likely to Leave (Multiple Risk Factors)
SELECT EmployeeNumber, JobRole, Age, MonthlyIncome, OverTime, JobSatisfaction, WorkLifeBalance
FROM Employee
WHERE OverTime = 'Yes'
  AND JobSatisfaction <= 2
  AND WorkLifeBalance <= 2
  AND Attrition = 'Yes'
ORDER BY MonthlyIncome ASC;


