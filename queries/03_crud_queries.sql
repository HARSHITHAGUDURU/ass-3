USE HCL_SQL_Assessment3;

INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City, Employee_Email)
VALUES (7, 'Anil', 101, 48000, 'Hyderabad', 'anil@example.com');

UPDATE Employee SET Salary = 50000 WHERE Employee_ID = 1;

DELETE FROM Employee WHERE Employee_ID = 7;

SELECT * FROM Employee WHERE Salary > 45000;

SELECT * FROM Employee WHERE City IN ('Hyderabad', 'Vijayawada');

SELECT * FROM Employee WHERE Salary BETWEEN 40000 AND 60000;

SELECT * FROM Employee WHERE Employee_Name LIKE 'P%';

SELECT * FROM Employee WHERE Employee_Name LIKE '%a%';

SELECT * FROM Employee WHERE Department_ID IS NULL;
