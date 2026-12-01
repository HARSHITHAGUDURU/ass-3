USE HCL_SQL_Assessment3;

CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

CREATE INDEX idx_employee_city ON Employee(City);

CREATE TABLE IF NOT EXISTS Constraint_Demo (
    Demo_ID INT PRIMARY KEY,                         -- PRIMARY KEY
    Person_Name VARCHAR(80) NOT NULL,                -- NOT NULL
    Email VARCHAR(120) UNIQUE,                       -- UNIQUE
    Age INT CHECK (Age >= 18),                       -- CHECK
    Department_ID INT,
    CONSTRAINT fk_demo_department FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
) ENGINE=InnoDB;
