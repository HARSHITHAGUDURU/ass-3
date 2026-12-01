USE HCL_SQL_Assessment3;

INSERT INTO Department (Department_ID, Department_Name) VALUES
(101, 'CSE'), (102, 'ECE'), (103, 'EEE'), (104, 'IT');

INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City, Employee_Email) VALUES
(1, 'Ravi', 101, 45000, 'Vijayawada', 'ravi@example.com'),
(2, 'Priya', 102, 55000, 'Hyderabad', 'priya@example.com'),
(3, 'Kiran', 101, 60000, 'Guntur', 'kiran@example.com'),
(4, 'Sita', 103, 40000, 'Vijayawada', 'sita@example.com'),
(5, 'Arjun', NULL, 35000, 'Chennai', 'arjun@example.com'),
(6, 'Meena', 104, 65000, 'Hyderabad', 'meena@example.com');

INSERT INTO Project (Project_ID, Project_Name, Department_ID, Budget) VALUES
(201, 'Automation', 101, 500000),
(202, 'AI Project', 102, 800000),
(203, 'Cloud Migration', 104, 600000),
(204, 'Security Testing', 101, 400000);
