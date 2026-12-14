-- CREATING A NEW DATABE --
CREATE DATABASE CompanyPraticeDB;

-- USING THE CREATED NEW DATABSE --
USE CompanyPraticeDB;

-- CREATING TABLES --
-- CREATING DEPARTMENT TABLE --
CREATE TABLE Department
(
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(50) NOT NULL,
  Location VARCHAR(50)
);

-- CREATING EMPLOYEE TABLE --
CREATE TABLE Employee
(
  EmployeeID INT PRIMARY KEY ,
  EmployeeName VARCHAR(50) NOT NULL ,
  Age INT,
  Gender VARCHAR(10),
  Salary DECIMAL(10,2),
  DepartmentID INT,
  FOREIGN KEY (DepartmentID)
       REFERENCES Department(DepartmentID)
);

-- CREATING PRODUCT TABLE --
CREATE TABLE Product 
(
  ProductID INT PRIMARY KEY ,
  ProductName VARCHAR(50),
  Category VARCHAR(50),
  Price Decimal(10,2),
  Quantitty INT 
);

-- INSERTING THE INPUT VALUES --

-- INSERTING DEPARTMENT RECORDS --
INSERT INTO Department VALUES
(1, 'IT', 'Hyderabad'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Chennai'),
(4, 'Sales', 'Mumbai');

INSERT INTO Employee VALUES
(101, 'Dinesh', 21, 'Male', 25000, 1),
(102, 'Rahul', 23, 'Male', 30000, 2),
(103, 'Priya', 22, 'Female', 28000, 1),
(104, 'Arjun', 25, 'Male', 35000, 3),
(105, 'Sneha', 24, 'Female', 32000, 4),
(106, 'Kiran', 26, 'Male', 40000, 1),
(107, 'Anjali', 23, 'Female', 27000, 2),
(108, 'Vijay', 28, 'Male', 45000, 3);


-- INSERT PRODUCT RECORDS
INSERT INTO Product VALUES
(201, 'Laptop', 'Electronics', 55000, 10),
(202, 'Mouse', 'Accessories', 500, 50),
(203, 'Keyboard', 'Accessories', 1200, 30),
(204, 'Monitor', 'Electronics', 15000, 15),
(205, 'Laptop Bag', 'Accessories', 900, 25);

-- ORDER BY --
-- 1. LOWEST TO HIGHEST SALARY --
SELECT * FROM Employee
ORDER BY Salary ASC;

-- 2. HIGHEST TO LOWEST SALARY --
SELECT * FROM Employee 
ORDER BY Salary DESC;

-- 3. EMPLOYEE NAMES IN ORDER --
SELECT * FROM Employee
ORDER BY EmployeeName ASC;

-- 4. SORT BY DEPARTMENT AND SALARY --
SELECT * FROM Employee
ORDER BY DepartmentID ASC, Salary DESC;

-- DISTINCT --

-- 5. DISPLAY UNIQUE GENDERS --
SELECT DISTINCT Gender
FROM Employee;

-- 6. DISPLAY UNIQUE DEPARTMENT IDS --
SELECT DISTINCT DepartmentID
FROM Employee;

-- 7. DISPLAY UNIQUE LOCATIONS --
SELECT DISTINCT Location
FROM Department;

-- 8. DISPLAY UNIQE PRODUCT CATEGORIES --
SELECT DISTINCT Category
FROM Product;

-- ALIAS --

-- 9. COLUMN ALIAS --
SELECT
	EmployeeID AS 'Employee ID',
    EmployeeName AS 'Employee Name',
    Salary AS 'Monthly Salary'
FROM Employee;

-- 10. TABLE ALIAS
SELECT
   E.EmployeeName,
   E.Salary
FROM Employee AS E;

-- JOINING MULTIPLE TABLES --

-- 11. EMPLOYEE DETAILS WITH DEPARTMENT NAME --
SELECT
    E.EmployeeID AS 'Employee ID',
    E.EmployeeName AS 'Employee Name',
    D.DepartmentName AS 'Department Name',
    E.Salary AS 'Monthly Salary'
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;

-- SORTED REPORTS --

-- 12. EMPLOYEE SALARY REPORT --
SELECT
    E.EmployeeName AS 'Employee Name',
    D.DepartmentName AS 'Department',
    E.Salary AS 'Monthly Salary'
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
ORDER BY E.Salary DESC;

-- 13. DEPARTMENT-WISE EMPLOYEE REPORT --
SELECT
    D.DepartmentName AS 'Department',
    E.EmployeeName AS 'Employee Name',
    E.Salary AS 'Salary'
FROM Department AS D
INNER JOIN Employee AS E
ON D.DepartmentID = E.DepartmentID
ORDER BY D.DepartmentName ASC, E.EmployeeName ASC;

-- 14. PRODUCT PRICE REPORT
SELECT
    ProductName AS 'Product Name',
    Category AS 'Product Category',
    Price AS 'Product Price'
FROM Product
ORDER BY Price DESC;

-- 15. UNIQUE DEPARTMENTS WITH EMPLOYEE RECORDS
SELECT DISTINCT
    D.DepartmentName AS 'Department Name'
FROM Department AS D
INNER JOIN Employee AS E
ON D.DepartmentID = E.DepartmentID
ORDER BY D.DepartmentName ASC;

-- DISPLAY ALL TABLES

SELECT * FROM Employee;
SELECT * FROM Department;
SELECT * FROM Product;
  