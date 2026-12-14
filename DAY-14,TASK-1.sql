
CREATE DATABASE KEYS_PRACTICE;

USE KEYS_PRACTICE;

-- 1. PRIMARY KEY

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Age INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(101, 'Dinesh', 21, 25000),
(102, 'Rahul', 23, 30000),
(103, 'Priya', 22, 28000),
(104, 'Arjun', 24, 35000),
(105, 'Sneha', 25, 40000);

-- 2. FOREIGN KEY

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

INSERT INTO Department VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

CREATE TABLE EmployeeDetails
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Department(DepartmentID)
);

INSERT INTO EmployeeDetails VALUES
(201, 'Kiran', 1),
(202, 'Manoj', 2),
(203, 'Pooja', 1),
(204, 'Varun', 3),
(205, 'Anjali', 4);

-- 3. CANDIDATE KEY AND ALTERNATE KEY

CREATE TABLE CandidateEmployee
(
    EmployeeID INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(15) UNIQUE,
    EmployeeName VARCHAR(50)
);

INSERT INTO CandidateEmployee VALUES
(301, 'kiran@gmail.com', '9876543210', 'Kiran'),
(302, 'manoj@gmail.com', '9876543211', 'Manoj'),
(303, 'pooja@gmail.com', '9876543212', 'Pooja'),
(304, 'varun@gmail.com', '9876543213', 'Varun');

-- EmployeeID, Email and PhoneNumber are
-- candidate keys because each is unique.
-- EmployeeID is selected as Primary Key.
-- Email and PhoneNumber are Alternate Keys.

-- 4. COMPOSITE KEY

CREATE TABLE StudentCourse
(
    StudentID INT,
    CourseID INT,
    StudentName VARCHAR(50),
    Marks INT,
    PRIMARY KEY (StudentID, CourseID)
);

INSERT INTO StudentCourse VALUES
(1, 101, 'Dinesh', 85),
(1, 102, 'Dinesh', 90),
(2, 101, 'Rahul', 78),
(2, 103, 'Rahul', 88),
(3, 102, 'Priya', 95);

-- 5. UNIQUE KEY

CREATE TABLE Product
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    ProductCode VARCHAR(20) UNIQUE,
    Price DECIMAL(10,2)
);

INSERT INTO Product VALUES
(1, 'Laptop', 'PRD101', 55000),
(2, 'Mobile', 'PRD102', 25000),
(3, 'Keyboard', 'PRD103', 1500),
(4, 'Mouse', 'PRD104', 800),
(5, 'Monitor', 'PRD105', 12000);

-- 6. SUPER KEY

CREATE TABLE Customer
(
    CustomerID INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Customer VALUES
(1, 'dinesh@gmail.com', 'Dinesh', 'Hyderabad'),
(2, 'rahul@gmail.com', 'Rahul', 'Chennai'),
(3, 'priya@gmail.com', 'Priya', 'Bangalore'),
(4, 'arjun@gmail.com', 'Arjun', 'Mumbai');

-- Examples of Super Keys:
-- CustomerID
-- Email
-- CustomerID + CustomerName
-- CustomerID + Email
-- CustomerID + Email + City

-- 7. COMPOSITE FOREIGN KEY

CREATE TABLE Course
(
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID)
);

CREATE TABLE CourseMarks
(
    StudentID INT,
    CourseID INT,
    Marks INT,
    FOREIGN KEY (StudentID, CourseID)
    REFERENCES Course(StudentID, CourseID)
);

INSERT INTO Course VALUES
(1, 101),
(1, 102),
(2, 101),
(3, 103);

INSERT INTO CourseMarks VALUES
(1, 101, 85),
(1, 102, 90),
(2, 101, 78),
(3, 103, 95);

-- DISPLAY ALL TABLES

SELECT * FROM Employee;

SELECT * FROM Department;

SELECT * FROM EmployeeDetails;

SELECT * FROM CandidateEmployee;

SELECT * FROM StudentCourse;

SELECT * FROM Product;

SELECT * FROM Customer;

SELECT * FROM Course;

SELECT * FROM CourseMarks;

-- DISPLAY TABLE STRUCTURE AND KEYS

SHOW CREATE TABLE Employee;

SHOW CREATE TABLE EmployeeDetails;

SHOW CREATE TABLE CandidateEmployee;

SHOW CREATE TABLE StudentCourse;

SHOW CREATE TABLE Product;

SHOW CREATE TABLE CourseMarks;
