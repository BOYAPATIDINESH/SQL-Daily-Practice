-- CREATE DATABASE--
CREATE DATABASE TECHCORP_DB;
GO

--USING THE CREATED DATABASE--
USE TECHCORP_DB;
GO

-- CREATE EMPLOYEE TABLE--

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    CompanyName VARCHAR(100) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    IsActive BIT
);
GO

-- INSERT EMPLOYEE VALUES--

INSERT INTO Employee
(EmployeeID, EmployeeName, DepartmentID, CompanyName, Age, Gender, Email, Salary, JoiningDate, IsActive)
VALUES
(111, 'Karthik', 11, 'TechNova Solutions', 24, 'Male', 'karthik@gmail.com', 32000, '2025-02-10', 1),
(112, 'Meena', 12, 'TechNova Solutions', 26, 'Female', 'meena@gmail.com', 38000, '2024-07-15', 1),
(113, 'Vikram', 13, 'TechNova Solutions', 23, 'Male', 'vikram@gmail.com', 29000, '2025-04-20', 1),
(114, 'Ananya', 14, 'TechNova Solutions', 27, 'Female', 'ananya@gmail.com', 42000, '2023-09-12', 1),
(115, 'Sanjay', 15, 'TechNova Solutions', 25, 'Male', 'sanjay@gmail.com', 35000, '2024-12-05', 0),
(116, 'Aravind', 16, 'TechNova Solutions', 28, 'Male', 'aravind@gmail.com', 45000, '2023-06-18', 1),
(117, 'Kavya', 17, 'TechNova Solutions', 22, 'Female', 'kavya@gmail.com', 27000, '2025-07-10', 1);
GO

-- CREATE DEPARTMENT TABLE--

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    TeamNumber INT,
    Location VARCHAR(50),
    TeamLeaderName VARCHAR(50),
    ManagerName VARCHAR(50),
    ProductID INT
);
GO

-- INSERT DEPARTMENT VALUES--

INSERT INTO Department
(DepartmentID, DepartmentName, TeamNumber, Location, TeamLeaderName, ManagerName, ProductID)
VALUES
(11, 'Development', 201, 'Hyderabad', 'Naveen', 'Prakash', 301),
(12, 'Recruitment', 202, 'Chennai', 'Divya', 'Mohan', 302),
(13, 'Accounting', 203, 'Bangalore', 'Srinivas', 'Rohit', 303),
(14, 'Digital Marketing', 204, 'Pune', 'Harish', 'Deepak', 304),
(15, 'Customer Support', 205, 'Mumbai', 'Keerthi', 'Ajay', 305),
(16, 'Testing', 206, 'Hyderabad', 'Ramesh', 'Sandeep', 306),
(17, 'Data Analytics', 207, 'Chennai', 'Lakshmi', 'Arun', 307);
GO

-- CREATE PRODUCT TABLE--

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

-- INSERT PRODUCT VALUES--

INSERT INTO Product
(ProductID, ProductName, Category, Price, Quantity, ManufactureDate, IsAvailable)
VALUES
(301, 'Desktop Computer', 'Electronics', 65000, 12, '2025-02-15', 1),
(302, 'Wireless Headphones', 'Electronics', 4500, 25, '2025-03-10', 1),
(303, 'Mechanical Keyboard', 'Accessories', 2500, 60, '2025-04-05', 1),
(304, 'Gaming Mouse', 'Accessories', 1800, 45, '2025-05-12', 1),
(305, 'Executive Desk', 'Furniture', 12500, 18, '2025-06-20', 0),
(306, 'Laptop', 'Electronics', 72000, 15, '2025-07-10', 1),
(307, 'Smart Monitor', 'Electronics', 18500, 20, '2025-08-05', 1);
GO

-- CONNECT EMPLOYEE TO DEPARTMENT--

ALTER TABLE Employee
ADD CONSTRAINT FK_Employee_Department
FOREIGN KEY (DepartmentID)
REFERENCES Department(DepartmentID);
GO

-- CONNECT DEPARTMENT TO PRODUCT--

ALTER TABLE Department
ADD CONSTRAINT FK_Department_Product
FOREIGN KEY (ProductID)
REFERENCES Product(ProductID);
GO

-- DISPLAY EMPLOYEE TABLE--

SELECT * FROM Employee;
GO

-- DISPLAY DEPARTMENT TABLE--

SELECT * FROM Department;
GO

-- DISPLAY PRODUCT TABLE--

SELECT * FROM Product;
GO

-- DISPLAY ALL CONNECTED TABLES--

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID,
    E.CompanyName,
    E.Age,
    E.Gender,
    E.Email,
    E.Salary,
    E.JoiningDate,
    E.IsActive,

    D.DepartmentName,
    D.TeamNumber,
    D.Location,
    D.TeamLeaderName,
    D.ManagerName,

    P.ProductID,
    P.ProductName,
    P.Category,
    P.Price,
    P.Quantity,
    P.IsAvailable

FROM Employee AS E

INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID

INNER JOIN Product AS P
ON D.ProductID = P.ProductID;
GO
