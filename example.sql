-- Create a database
CREATE DATABASE PracticeDB;

-- Select the database
USE PracticeDB;

-- Create Employee table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    Location VARCHAR(50)
);

-- Insert employee records
INSERT INTO Employee VALUES
(101, 'Dinesh', 21, 'Male', 25000, 'Hyderabad'),
(102, 'Rahul', 23, 'Male', 30000, 'Bangalore'),
(103, 'Priya', 22, 'Female', 28000, 'Hyderabad'),
(104, 'Arjun', 25, 'Male', 35000, 'Chennai'),
(105, 'Sneha', 24, 'Female', 32000, 'Bangalore'),
(106, 'Kiran', 26, 'Male', 40000, 'Hyderabad');

-- Display all employees
SELECT * FROM Employee;

-- 1. ORDER BY ASC
SELECT * FROM Employee
ORDER BY Salary ASC;

-- 2. ORDER BY DESC
SELECT * FROM Employee
ORDER BY Salary DESC;

-- 3. DISTINCT
SELECT DISTINCT Location
FROM Employee;

-- 4. ALIAS
SELECT
    EmployeeName AS 'Employee Name',
    Salary AS 'Monthly Salary'
FROM Employee;

-- 5. Combined report
SELECT
    EmployeeID AS 'ID',
    EmployeeName AS 'Employee Name',
    Salary AS 'Salary'
FROM Employee
ORDER BY Salary DESC;