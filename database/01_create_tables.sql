-- SQL Assessment 3: Create database and tables
CREATE DATABASE IF NOT EXISTS HCL_SQL_Assessment3;
USE HCL_SQL_Assessment3;

CREATE TABLE IF NOT EXISTS Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary >= 0),
    City VARCHAR(60),
    Employee_Email VARCHAR(120) UNIQUE,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Project (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT NOT NULL,
    Budget DECIMAL(12,2) NOT NULL CHECK (Budget >= 0),
    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;
