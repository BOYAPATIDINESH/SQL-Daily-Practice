
-- 1. CREATE DATABASE

CREATE DATABASE CompanyLearningDB;

USE CompanyLearningDB;

-- 2. CREATE DEPARTMENT TABLE

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

-- 3. CREATE EMPLOYEE TABLE

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    Location VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
);

-- 4. CREATE PRODUCT TABLE

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);

-- 5. INSERT DEPARTMENT RECORDS

INSERT INTO Department VALUES
(1, 'IT', 'Hyderabad'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Chennai'),
(4, 'Sales', 'Mumbai'),
(5, 'Marketing', 'Hyderabad');

-- 6. INSERT EMPLOYEE RECORDS

INSERT INTO Employee VALUES
(101, 'Dinesh', 21, 'Male', 25000, 'Hyderabad', 1),
(102, 'Rahul', 23, 'Male', 30000, 'Bangalore', 2),
(103, 'Priya', 22, 'Female', 28000, 'Hyderabad', 1),
(104, 'Arjun', 25, 'Male', 35000, 'Chennai', 3),
(105, 'Sneha', 24, 'Female', 32000, 'Mumbai', 4),
(106, 'Kiran', 26, 'Male', 40000, 'Hyderabad', 1),
(107, 'Anjali', 23, 'Female', 27000, 'Bangalore', 2),
(108, 'Vijay', 28, 'Male', 45000, 'Chennai', 3),
(109, 'Pooja', 22, 'Female', 29000, 'Hyderabad', 5),
(110, 'Manoj', 27, 'Male', 38000, 'Mumbai', 4),
(111, 'Ravi', 25, 'Male', 33000, 'Chennai', 1),
(112, 'Divya', 24, 'Female', 36000, 'Mumbai', 5),
(113, 'Suresh', 29, 'Male', 50000, 'Hyderabad', 3),
(114, 'Keerthi', 21, 'Female', 26000, 'Bangalore', 2),
(115, 'Naveen', 26, 'Male', 42000, 'Chennai', 4),
(116, 'Swathi', 23, 'Female', 31000, 'Mumbai', 1),
(117, 'Ajay', 30, 'Male', 55000, 'Hyderabad', 2),
(118, 'Meena', 27, 'Female', 39000, 'Bangalore', 3),
(119, 'Charan', 22, 'Male', 24000, 'Chennai', 5),
(120, 'Lakshmi', 25, 'Female', 34000, 'Hyderabad', 4);

-- 7. INSERT PRODUCT RECORDS
 
INSERT INTO Product VALUES
(201, 'Laptop', 'Electronics', 55000, 10),
(202, 'Mouse', 'Accessories', 500, 50),
(203, 'Keyboard', 'Accessories', 1200, 30),
(204, 'Monitor', 'Electronics', 15000, 15),
(205, 'Laptop Bag', 'Accessories', 900, 25),
(206, 'Printer', 'Electronics', 12000, 8),
(207, 'Headphones', 'Accessories', 2500, 20);

-- 8. BASIC SELECT

SELECT * FROM Employee;

SELECT * FROM Department;

SELECT * FROM Product;

-- 9. WHERE CLAUSE

SELECT * FROM Employee
WHERE Salary > 30000;

-- Employees whose age is 25
SELECT * FROM Employee
WHERE Age = 25;

-- Employees from Hyderabad
SELECT * FROM Employee
WHERE Location = 'Hyderabad';

-- 10. AND OPERATOR

-- Salary greater than 30000 AND age greater than 25
SELECT * FROM Employee
WHERE Salary > 30000 AND Age > 25;

-- Male employees from Hyderabad
SELECT * FROM Employee
WHERE Gender = 'Male' AND Location = 'Hyderabad';

-- Employees earning at least 30000 and aged 25 or above
SELECT * FROM Employee
WHERE Salary >= 30000 AND Age >= 25;

-- 11. OR OPERATOR

-- At least one condition must be TRUE

-- Employees from Hyderabad OR Bangalore
SELECT * FROM Employee
WHERE Location = 'Hyderabad' OR Location = 'Bangalore';

-- Employees whose salary is below 25000 OR above 40000
SELECT * FROM Employee
WHERE Salary < 25000 OR Salary > 40000;

-- Male OR Female employees aged 30
SELECT * FROM Employee
WHERE Gender = 'Male' OR Age = 30;

-- 12. IN OPERATOR

-- Match any value in the given list

-- Employees from selected locations
SELECT * FROM Employee
WHERE Location IN ('Hyderabad', 'Chennai');

-- Employees belonging to selected departments
SELECT * FROM Employee
WHERE DepartmentID IN (1, 3, 5);

-- Products in selected categories
SELECT * FROM Product
WHERE Category IN ('Electronics', 'Accessories');

-- 13. BETWEEN OPERATOR

-- Salary between 25000 and 40000
SELECT * FROM Employee
WHERE Salary BETWEEN 25000 AND 40000;

-- Employees aged between 22 and 26
SELECT * FROM Employee
WHERE Age BETWEEN 22 AND 26;

-- Products priced between 1000 and 20000
SELECT * FROM Product
WHERE Price BETWEEN 1000 AND 20000;

-- 14. COMBINE AND, OR, IN, BETWEEN

-- Employees from Hyderabad with salary between
-- 25000 and 40000
SELECT * FROM Employee
WHERE Location = 'Hyderabad'
AND Salary BETWEEN 25000 AND 40000;

-- Employees from Hyderabad or Chennai
-- whose salary is above 30000
SELECT * FROM Employee
WHERE (Location = 'Hyderabad' OR Location = 'Chennai')
AND Salary > 30000;

-- Employees in departments 1, 2 or 3
-- with age between 22 and 27
SELECT * FROM Employee
WHERE DepartmentID IN (1, 2, 3)
AND Age BETWEEN 22 AND 27;

-- 15. ORDER BY

-- Lowest salary to highest salary
SELECT * FROM Employee
ORDER BY Salary ASC;

-- Highest salary to lowest salary
SELECT * FROM Employee
ORDER BY Salary DESC;

-- Sort employee names alphabetically
SELECT * FROM Employee
ORDER BY EmployeeName ASC;

-- 16. DISTINCT

-- Unique locations
SELECT DISTINCT Location
FROM Employee;

-- Unique genders
SELECT DISTINCT Gender
FROM Employee;

-- Unique product categories
SELECT DISTINCT Category
FROM Product;

-- 17. ALIAS

-- Column aliases
SELECT
    EmployeeID AS 'Employee ID',
    EmployeeName AS 'Employee Name',
    Salary AS 'Monthly Salary'
FROM Employee;

-- Table aliases
SELECT
    E.EmployeeName,
    E.Salary
FROM Employee AS E;

-- 18. JOIN EMPLOYEE AND DEPARTMENT

SELECT
    E.EmployeeID AS 'Employee ID',
    E.EmployeeName AS 'Employee Name',
    D.DepartmentName AS 'Department',
    D.Location AS 'Department Location',
    E.Salary AS 'Monthly Salary'
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;

-- 19. FINAL FILTERED AND SORTED REPORT

SELECT
    E.EmployeeID AS 'Employee ID',
    E.EmployeeName AS 'Employee Name',
    E.Age AS 'Employee Age',
    D.DepartmentName AS 'Department',
    E.Location AS 'Employee Location',
    E.Salary AS 'Monthly Salary'
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Salary BETWEEN 25000 AND 45000
AND E.Location IN ('Hyderabad', 'Chennai')
ORDER BY E.Salary DESC;

-- 20. DEPARTMENT-WISE SALARY REPORT

SELECT
    D.DepartmentName AS 'Department Name',
    E.EmployeeName AS 'Employee Name',
    E.Salary AS 'Employee Salary'
FROM Department AS D
INNER JOIN Employee AS E
ON D.DepartmentID = E.DepartmentID
WHERE E.Age BETWEEN 22 AND 28
ORDER BY D.DepartmentName ASC, E.Salary DESC;

-- 21. DISPLAY ALL TABLE RECORDS --

SELECT * FROM Department;
SELECT * FROM Employee;
SELECT * FROM Product;
