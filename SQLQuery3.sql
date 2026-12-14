--CREATING NEW DATABASE ---
CREATE DATABASE COMPANY2;
GO 

--USING THE DATABASE WHICH IS CREATED --
USE COMPANY2;
GO

--CREATING EMPLOYEE TABLE --
CREATE TABLE Employee
(
  EmployeeID INT PRIMARY KEY,
  EmployeeName VARCHAR(50) NOT NULL,
  Age INT,
  Gender VARCHAR(10),
  Email VARCHAR(100),
  Salary DECIMAL (10,2),
  JoiningDate DATE,
  IsActive BIT
);
GO

--GIVING INPUT VALUES FOR THE EMPLOYEE TABLE --

INSERT INTO Employee
(EmployeeID, EmployeeName, Age, Gender, Email, Salary, JoiningDate, IsActive)
VALUES
(101, 'Dinesh', 21, 'Male', 'dinesh@gmail.com', 25000.00, '2025-01-10', 1),
(102, 'Rahul', 23, 'Male', 'rahul@gmail.com', 30000.00, '2024-06-15', 1),
(103, 'Priya', 22, 'Female', 'priya@gmail.com', 28000.00, '2025-03-20', 1),
(104, 'Arjun', 25, 'Male', 'arjun@gmail.com', 35000.00, '2023-08-12', 1),
(105, 'Sneha', 24, 'Female', 'sneha@gmail.com', 32000.00, '2024-11-05', 0);
GO 


--CREATING DEPARTMENT TABLE--
CREATE TABLE Department
(
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(50) NOT NULL,
  TeamNumber INT,
  Location VARCHAR(50),
  TeamLeaderName VARCHAR(50),
  ManagerName VARCHAR(50)
);
GO

--GIVING INPUT VALUES FOR DEPARTMENT TABLE --
INSERT INTO Department
(DepartmentID, DepartmentName, TeamNumber, Location, TeamLeaderName, ManagerName)
VALUES
(1, 'IT', 101, 'Hyderabad', 'Ramesh', 'Suresh'),
(2, 'HR', 102, 'Chennai', 'Kiran', 'Mahesh'),
(3, 'Finance', 103, 'Bangalore', 'Priya', 'Rajesh'),
(4, 'Marketing', 104, 'Mumbai', 'Arun', 'Vijay'),
(5, 'Sales', 105, 'Delhi', 'Rahul', 'Kumar');
GO

--CREATING PRODUCT TABLE--
CREATE TABLE Product
(
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(110) NOT NULL,
  Category VARCHAR(50),
  Price DECIMAL(10,2),
  Quantity INT,
  ManufactureDate DATE,
  IsAvailable BIT
);
GO

--GIVING INPUT VALUES FOR PRODUCT TABLE --
INSERT INTO Product
(ProductID, ProductName, Category, Price, Quantity, ManufactureDate, IsAvailable)
VALUES
(201, 'Laptop', 'Electronics', 55000.00, 10, '2025-01-15', 1),
(202, 'Mobile', 'Electronics', 25000.00, 20, '2025-02-10', 1),
(203, 'Keyboard', 'Accessories', 1200.00, 50, '2025-03-05', 1),
(204, 'Mouse', 'Accessories', 600.00, 40, '2025-04-12', 1),
(205, 'Office Chair', 'Furniture', 7500.00, 15, '2025-05-20', 0);
GO


--DISPLAYING ALL THE TABLES AT A TIME--
SELECT * FROM Employee;
SELECT * FROM Department;
SELECT * FROM Product;
GO