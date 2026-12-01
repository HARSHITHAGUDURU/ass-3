USE HCL_SQL_Assessment3;

SELECT e.Employee_Name, d.Department_Name
FROM Employee e
INNER JOIN Department d ON e.Department_ID = d.Department_ID;

SELECT e.Employee_ID, e.Employee_Name, d.Department_Name
FROM Employee e
LEFT JOIN Department d ON e.Department_ID = d.Department_ID;

SELECT d.Department_ID, d.Department_Name, e.Employee_Name
FROM Employee e
RIGHT JOIN Department d ON e.Department_ID = d.Department_ID;

SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
LEFT JOIN Department d ON e.Department_ID = d.Department_ID
UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
RIGHT JOIN Department d ON e.Department_ID = d.Department_ID;

SELECT d.Department_ID, d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT d.Department_Name, AVG(e.Salary) AS Average_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;

SELECT MAX(Salary) AS Maximum_Salary, MIN(Salary) AS Minimum_Salary
FROM Employee;

SELECT d.Department_Name, COALESCE(SUM(e.Salary), 0) AS Total_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT d.Department_Name,
       COUNT(CASE WHEN e.Salary > 50000 THEN 1 END) AS Employees_Above_50000
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;
