-- 1. CREATE DATABASE

CREATE DATABASE GROUP_BY_PRACTICE;

USE GROUP_BY_PRACTICE;

--  CREATE EMPLOYEE TABLE

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    JoiningDate DATE
);

--  INSERT 20 EMPLOYEE RECORDS

INSERT INTO Employee VALUES
(101, 'Dinesh', 'IT', 'Male', 35000, '2024-01-10'),
(102, 'Rahul', 'HR', 'Male', 28000, '2023-05-15'),
(103, 'Priya', 'IT', 'Female', 45000, '2022-03-20'),
(104, 'Arjun', 'Sales', 'Male', 30000, '2023-07-12'),
(105, 'Sneha', 'HR', 'Female', 32000, '2024-02-18'),
(106, 'Kumar', 'IT', 'Male', 40000, '2022-08-25'),
(107, 'Anjali', 'Finance', 'Female', 38000, '2023-04-11'),
(108, 'Vikram', 'Sales', 'Male', 35000, '2022-11-05'),
(109, 'Pooja', 'IT', 'Female', 42000, '2023-09-14'),
(110, 'Manoj', 'HR', 'Male', 30000, '2024-06-21'),
(111, 'Kiran', 'Finance', 'Male', 45000, '2022-12-01'),
(112, 'Divya', 'Sales', 'Female', 40000, '2023-02-17'),
(113, 'Ramesh', 'IT', 'Male', 50000, '2021-10-09'),
(114, 'Swathi', 'HR', 'Female', 35000, '2022-05-19'),
(115, 'Suresh', 'Finance', 'Male', 42000, '2023-08-23'),
(116, 'Meena', 'Sales', 'Female', 32000, '2024-03-16'),
(117, 'Ajay', 'IT', 'Male', 38000, '2023-01-30'),
(118, 'Kavya', 'Finance', 'Female', 48000, '2021-07-22'),
(119, 'Naveen', 'Sales', 'Male', 45000, '2022-09-13'),
(120, 'Harika', 'HR', 'Female', 40000, '2023-12-08');

-- 4. CREATE PRODUCT TABLE

CREATE TABLE Product
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);


--  INSERT 15 PRODUCT RECORDS

INSERT INTO Product VALUES
(201, 'Laptop', 'Electronics', 55000, 10),
(202, 'Mobile', 'Electronics', 25000, 20),
(203, 'Keyboard', 'Electronics', 1500, 30),
(204, 'Mouse', 'Electronics', 800, 40),
(205, 'Chair', 'Furniture', 5000, 15),
(206, 'Table', 'Furniture', 8000, 10),
(207, 'Sofa', 'Furniture', 25000, 5),
(208, 'Bed', 'Furniture', 30000, 4),
(209, 'Shirt', 'Clothing', 1200, 50),
(210, 'Jeans', 'Clothing', 2000, 35),
(211, 'Jacket', 'Clothing', 3500, 20),
(212, 'Shoes', 'Clothing', 2500, 25),
(213, 'Rice', 'Grocery', 60, 100),
(214, 'Sugar', 'Grocery', 50, 80),
(215, 'Oil', 'Grocery', 150, 60);

--  DISPLAY ALL TABLE RECORDS

SELECT * FROM Employee;

SELECT * FROM Product;

--  GROUP BY -  QUERIES

--  DISPLAY DEPARTMENT-WISE EMPLOYEE COUNT

SELECT
    Department,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Department;

--  DISPLAY DEPARTMENT-WISE TOTAL SALARY

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department;

--  DISPLAY DEPARTMENT-WISE AVERAGE SALARY

SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employee
GROUP BY Department;

-- DISPLAY DEPARTMENT-WISE HIGHEST SALARY

SELECT
    Department,
    MAX(Salary) AS HighestSalary
FROM Employee
GROUP BY Department;

--  DISPLAY DEPARTMENT-WISE LOWEST SALARY

SELECT
    Department,
    MIN(Salary) AS LowestSalary
FROM Employee
GROUP BY Department;


--  DISPLAY GENDER-WISE EMPLOYEE COUNT

SELECT
    Gender,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Gender;

--  DISPLAY DEPARTMENT-WISE MALE AND FEMALE COUNT

SELECT
    Department,
    Gender,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Department, Gender;

--  DISPLAY EMPLOYEES JOINED IN EACH YEAR

SELECT
    YEAR(JoiningDate) AS JoiningYear,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY YEAR(JoiningDate);

--  HAVING - BASIC QUERIES

--  DEPARTMENTS HAVING MORE THAN 3 EMPLOYEES

SELECT
    Department,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 3;

--  DEPARTMENTS HAVING TOTAL SALARY ABOVE 150000

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department
HAVING SUM(Salary) > 150000;

--  DEPARTMENTS HAVING AVERAGE SALARY ABOVE 35000

SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employee
GROUP BY Department
HAVING AVG(Salary) > 35000;

--  DEPARTMENTS HAVING HIGHEST SALARY ABOVE 40000

SELECT
    Department,
    MAX(Salary) AS HighestSalary
FROM Employee
GROUP BY Department
HAVING MAX(Salary) > 40000;

--  DEPARTMENTS HAVING LOWEST SALARY ABOVE 30000

SELECT
    Department,
    MIN(Salary) AS LowestSalary
FROM Employee
GROUP BY Department
HAVING MIN(Salary) > 30000;

--  DEPARTMENTS HAVING MORE THAN 2 FEMALE EMPLOYEES

SELECT
    Department,
    COUNT(*) AS FemaleEmployees
FROM Employee
WHERE Gender = 'Female'
GROUP BY Department
HAVING COUNT(*) > 2;

--  WHERE + GROUP BY + HAVING

--  GROUP EMPLOYEES WHOSE SALARY IS ABOVE 30000

SELECT
    Department,
    COUNT(*) AS TotalEmployees
FROM Employee
WHERE Salary > 30000
GROUP BY Department;

--  DEPARTMENTS HAVING TOTAL SALARY ABOVE 100000
-- ONLY CONSIDERING EMPLOYEES EARNING ABOVE 30000

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employee
WHERE Salary > 30000
GROUP BY Department
HAVING SUM(Salary) > 100000;

--  DEPARTMENTS HAVING MORE THAN 2 MALE EMPLOYEES

SELECT
    Department,
    COUNT(*) AS MaleEmployees
FROM Employee
WHERE Gender = 'Male'
GROUP BY Department
HAVING COUNT(*) > 2;

--  DEPARTMENTS WITH AVERAGE SALARY ABOVE 35000
-- CONSIDERING ONLY SALARIES ABOVE 30000

SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employee
WHERE Salary > 30000
GROUP BY Department
HAVING AVG(Salary) > 35000;

--  GROUP BY WITH ORDER BY

--  DEPARTMENT-WISE TOTAL SALARY
-- HIGHEST TO LOWEST

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employee
GROUP BY Department
ORDER BY TotalSalary DESC;

--  DEPARTMENT-WISE EMPLOYEE COUNT
-- LOWEST TO HIGHEST

SELECT
    Department,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY Department
ORDER BY TotalEmployees ASC;

--  PRODUCT CATEGORY - GROUP BY

--  COUNT PRODUCTS IN EACH CATEGORY

SELECT
    Category,
    COUNT(*) AS TotalProducts
FROM Product
GROUP BY Category;

--  CATEGORY-WISE TOTAL STOCK

SELECT
    Category,
    SUM(Quantity) AS TotalStock
FROM Product
GROUP BY Category;

--  CATEGORY-WISE AVERAGE PRICE

SELECT
    Category,
    AVG(Price) AS AveragePrice
FROM Product
GROUP BY Category;

--  CATEGORY-WISE HIGHEST PRODUCT PRICE

SELECT
    Category,
    MAX(Price) AS HighestPrice
FROM Product
GROUP BY Category;

--  CATEGORY-WISE LOWEST PRODUCT PRICE

SELECT
    Category,
    MIN(Price) AS LowestPrice
FROM Product
GROUP BY Category;

--  PRODUCT CATEGORY - HAVING

--  CATEGORIES HAVING MORE THAN 3 PRODUCTS

SELECT
    Category,
    COUNT(*) AS TotalProducts
FROM Product
GROUP BY Category
HAVING COUNT(*) > 3;

--  CATEGORIES HAVING TOTAL STOCK ABOVE 50

SELECT
    Category,
    SUM(Quantity) AS TotalStock
FROM Product
GROUP BY Category
HAVING SUM(Quantity) > 50;

--  CATEGORIES HAVING AVERAGE PRICE ABOVE 5000

SELECT
    Category,
    AVG(Price) AS AveragePrice
FROM Product
GROUP BY Category
HAVING AVG(Price) > 5000;

--  CATEGORIES HAVING HIGHEST PRICE ABOVE 20000

SELECT
    Category,
    MAX(Price) AS HighestPrice
FROM Product
GROUP BY Category
HAVING MAX(Price) > 20000;

--  CATEGORIES HAVING TOTAL STOCK ABOVE 50
-- SORTED BY TOTAL STOCK

SELECT
    Category,
    SUM(Quantity) AS TotalStock
FROM Product
GROUP BY Category
HAVING SUM(Quantity) > 50
ORDER BY TotalStock DESC;