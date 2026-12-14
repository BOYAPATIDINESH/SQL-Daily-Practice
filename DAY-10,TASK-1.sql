
CREATE DATABASE AGGREGATE_PRACTICE_DB;

USE AGGREGATE_PRACTICE_DB;

-- EMPLOYEE TABLE --

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(101, 'Dinesh', 21, 'IT', 25000),
(102, 'Rahul', 23, 'IT', 30000),
(103, 'Priya', 22, 'HR', 28000),
(104, 'Arjun', 24, 'HR', 35000),
(105, 'Sneha', 25, 'Finance', 32000),
(106, 'Kiran', 26, 'Finance', 40000),
(107, 'Manoj', 27, 'Sales', 22000),
(108, 'Pooja', 23, 'Sales', 27000),
(109, 'Ravi', 28, 'IT', 45000),
(110, 'Anjali', 22, 'HR', 29000),
(111, 'Suresh', 30, 'Finance', 50000),
(112, 'Divya', 24, 'Sales', 31000);

-- PRODUCT TABLE --

CREATE TABLE Product
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

INSERT INTO Product VALUES
(201, 'Laptop', 'Electronics', 55000, 10),
(202, 'Mouse', 'Electronics', 500, 50),
(203, 'Keyboard', 'Electronics', 1200, 30),
(204, 'Chair', 'Furniture', 4500, 15),
(205, 'Table', 'Furniture', 8000, 8),
(206, 'Sofa', 'Furniture', 25000, 5),
(207, 'Notebook', 'Stationery', 100, 100),
(208, 'Pen', 'Stationery', 20, 200),
(209, 'Bag', 'Accessories', 1500, 25),
(210, 'Watch', 'Accessories', 3000, 12);

-- STUDENT TABLE --

CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    ClassName VARCHAR(20),
    Subject VARCHAR(30),
    Marks INT
);

INSERT INTO Student VALUES
(301, 'Dinesh', '10A', 'Maths', 85),
(302, 'Rahul', '10A', 'Maths', 75),
(303, 'Priya', '10A', 'Maths', 95),
(304, 'Arjun', '10A', 'Science', 80),
(305, 'Sneha', '10A', 'Science', 90),
(306, 'Kiran', '10B', 'Maths', 70),
(307, 'Manoj', '10B', 'Maths', 88),
(308, 'Pooja', '10B', 'Science', 92),
(309, 'Ravi', '10B', 'Science', 65),
(310, 'Anjali', '10B', 'Science', 78);

-- 1. EMPLOYEE SALARY REPORTS --

--  SUM() 
SELECT SUM(Salary) AS TotalSalary
FROM Employee;

--  AVG()

SELECT AVG(Salary) AS AverageSalary
FROM Employee;

--  COUNT()

SELECT COUNT(*) AS TotalEmployees
FROM Employee;

--  MAX()

SELECT MAX(Salary) AS HighestSalary
FROM Employee;

--  MIN()

SELECT MIN(Salary) AS LowestSalary
FROM Employee;

--  DEPARTMENT-WISE TOTAL SALARY

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department;

--  DEPARTMENT-WISE AVERAGE SALARY

SELECT Department, AVG(Salary) AS AverageSalary
FROM Employee
GROUP BY Department;

--  DEPARTMENT-WISE EMPLOYEE COUNT

SELECT Department, COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Department;

--  ALL AGGREGATE FUNCTIONS DEPARTMENT-WISE

SELECT
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employee
GROUP BY Department;

--  HAVING

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department
HAVING SUM(Salary) > 70000;

--  WHERE WITH AGGREGATE FUNCTIONS

SELECT
    COUNT(*) AS EmployeesAbove30000,
    AVG(Salary) AS AverageSalary
FROM Employee
WHERE Salary > 30000;

-- 12. DISTINCT

SELECT COUNT(DISTINCT Department) AS TotalDepartments
FROM Employee;

-- . ORDER BY

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department
ORDER BY TotalSalary DESC;

--  COMPLETE EMPLOYEE REPORT

SELECT
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    ROUND(AVG(Salary), 2) AS AverageSalary,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employee;


-- 2. PRODUCT STOCK REPORTS --

--  SUM()

SELECT SUM(StockQuantity) AS TotalStock
FROM Product;

--  AVG()

SELECT AVG(StockQuantity) AS AverageStock
FROM Product;

--  COUNT()

SELECT COUNT(*) AS TotalProducts
FROM Product;

--  MAX()

SELECT MAX(StockQuantity) AS HighestStock
FROM Product;

--  MIN()

SELECT MIN(StockQuantity) AS LowestStock
FROM Product;

--  CATEGORY-WISE TOTAL STOCK

SELECT Category, SUM(StockQuantity) AS TotalStock
FROM Product
GROUP BY Category;

--  CATEGORY-WISE AVERAGE STOCK

SELECT Category, AVG(StockQuantity) AS AverageStock
FROM Product
GROUP BY Category;

--  CATEGORY-WISE PRODUCT COUNT

SELECT Category, COUNT(*) AS TotalProducts
FROM Product
GROUP BY Category;

--  ALL AGGREGATE FUNCTIONS CATEGORY-WISE

SELECT
    Category,
    COUNT(*) AS TotalProducts,
    SUM(StockQuantity) AS TotalStock,
    AVG(StockQuantity) AS AverageStock,
    MAX(StockQuantity) AS HighestStock,
    MIN(StockQuantity) AS LowestStock
FROM Product
GROUP BY Category;

--  HAVING

SELECT Category, SUM(StockQuantity) AS TotalStock
FROM Product
GROUP BY Category
HAVING SUM(StockQuantity) > 50;

--  DISTINCT

SELECT COUNT(DISTINCT Category) AS TotalCategories
FROM Product;

-- ORDER BY

SELECT ProductName, StockQuantity
FROM Product
ORDER BY StockQuantity DESC;

--  TOTAL INVENTORY VALUE

SELECT SUM(Price * StockQuantity) AS TotalInventoryValue
FROM Product;

--  COMPLETE PRODUCT REPORT

SELECT
    COUNT(*) AS TotalProducts,
    SUM(StockQuantity) AS TotalStock,
    ROUND(AVG(StockQuantity), 2) AS AverageStock,
    MAX(StockQuantity) AS HighestStock,
    MIN(StockQuantity) AS LowestStock
FROM Product;

-- 3. STUDENT MARKS REPORTS --

--  SUM()

SELECT SUM(Marks) AS TotalMarks
FROM Student;

--  AVG()

SELECT AVG(Marks) AS AverageMarks
FROM Student;

--  COUNT()

SELECT COUNT(*) AS TotalStudents
FROM Student;

--  MAX()

SELECT MAX(Marks) AS HighestMarks
FROM Student;

--  MIN()

SELECT MIN(Marks) AS LowestMarks
FROM Student;

--  CLASS-WISE TOTAL MARKS

SELECT ClassName, SUM(Marks) AS TotalMarks
FROM Student
GROUP BY ClassName;

--  CLASS-WISE AVERAGE MARKS

SELECT ClassName, AVG(Marks) AS AverageMarks
FROM Student
GROUP BY ClassName;

--  SUBJECT-WISE AVERAGE MARKS

SELECT Subject, AVG(Marks) AS AverageMarks
FROM Student
GROUP BY Subject;

--  SUBJECT-WISE HIGHEST MARKS

SELECT Subject, MAX(Marks) AS HighestMarks
FROM Student
GROUP BY Subject;

--  CLASS-WISE STUDENT COUNT

SELECT ClassName, COUNT(*) AS TotalStudents
FROM Student
GROUP BY ClassName;

--  ALL AGGREGATE FUNCTIONS CLASS-WISE

SELECT
    ClassName,
    COUNT(*) AS TotalStudents,
    SUM(Marks) AS TotalMarks,
    AVG(Marks) AS AverageMarks,
    MAX(Marks) AS HighestMarks,
    MIN(Marks) AS LowestMarks
FROM Student
GROUP BY ClassName;

--  HAVING

SELECT Subject, AVG(Marks) AS AverageMarks
FROM Student
GROUP BY Subject
HAVING AVG(Marks) > 80;

--  DISTINCT

SELECT COUNT(DISTINCT Subject) AS TotalSubjects
FROM Student;

--  ORDER BY

SELECT StudentName, Subject, Marks
FROM Student
ORDER BY Marks DESC;

--  COMPLETE STUDENT REPORT

SELECT
    COUNT(*) AS TotalStudents,
    SUM(Marks) AS TotalMarks,
    ROUND(AVG(Marks), 2) AS AverageMarks,
    MAX(Marks) AS HighestMarks,
    MIN(Marks) AS LowestMarks
FROM Student;

-- DISPLAY ALL TABLES --

SELECT * FROM Employee;
SELECT * FROM Product;
SELECT * FROM Student;
