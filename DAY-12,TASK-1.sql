
--  CREATE DATABASE

CREATE DATABASE COMPANY_JOIN_DB;

USE COMPANY_JOIN_DB;


--  CREATE DEPARTMENT TABLE

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    Location VARCHAR(50),
    ManagerName VARCHAR(50)
);


--  CREATE EMPLOYEE TABLE

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Department(DepartmentID)
);


--  INSERT DEPARTMENT RECORDS

INSERT INTO Department VALUES
(101, 'Development', 'Pune', 'Rakesh'),
(102, 'Testing', 'Hyderabad', 'Naveen'),
(103, 'Accounts', 'Bangalore', 'Srinivas'),
(104, 'Support', 'Chennai', 'Praveen'),
(105, 'Administration', 'Mumbai', 'Anil');


--  INSERT EMPLOYEE RECORDS

INSERT INTO Employee VALUES
(201, 'Akhil', 24, 'Male', 'akhil@gmail.com', 32000, '2024-02-12', 101),
(202, 'Bhavana', 23, 'Female', 'bhavana@gmail.com', 29000, '2024-05-18', 102),
(203, 'Charan', 26, 'Male', 'charan@gmail.com', 42000, '2023-07-10', 101),
(204, 'Deepika', 25, 'Female', 'deepika@gmail.com', 35000, '2023-11-22', 103),
(205, 'Eshwar', 27, 'Male', 'eshwar@gmail.com', 46000, '2022-04-15', 104),
(206, 'Farah', 22, 'Female', 'farah@gmail.com', 27000, '2025-01-20', 102),
(207, 'Girish', 28, 'Male', 'girish@gmail.com', 51000, '2021-09-14', 103),
(208, 'Harika', 24, 'Female', 'harika@gmail.com', 33000, '2024-08-05', 101),
(209, 'Irfan', 29, 'Male', 'irfan@gmail.com', 48000, '2022-06-19', 104),
(210, 'Jyothi', 23, 'Female', 'jyothi@gmail.com', 30000, '2025-02-10', NULL),
(211, 'Karthik', 26, 'Male', 'karthik@gmail.com', 39000, '2023-03-25', 105),
(212, 'Lavanya', 25, 'Female', 'lavanya@gmail.com', 37000, '2023-12-08', 102),
(213, 'Mohan', 30, 'Male', 'mohan@gmail.com', 56000, '2020-10-17', 103),
(214, 'Nisha', 22, 'Female', 'nisha@gmail.com', 28000, '2025-04-12', NULL),
(215, 'Omkar', 27, 'Male', 'omkar@gmail.com', 44000, '2022-08-21', 101),
(216, 'Pallavi', 24, 'Female', 'pallavi@gmail.com', 34000, '2024-01-16', 104),
(217, 'Qasim', 28, 'Male', 'qasim@gmail.com', 49000, '2021-12-11', 105),
(218, 'Ritika', 23, 'Female', 'ritika@gmail.com', 31000, '2024-09-09', 102),
(219, 'Sanjay', 29, 'Male', 'sanjay@gmail.com', 53000, '2021-05-13', NULL),
(220, 'Tanvi', 26, 'Female', 'tanvi@gmail.com', 41000, '2022-11-28', 104);


-- DISPLAY BOTH TABLES

SELECT * FROM Employee;

SELECT * FROM Department;


--  INNER JOIN QUERIES


-- Display employee ID, name and department location

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.Location
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Display employees working in the Development department

SELECT
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Development';


-- Display employees whose age is above 25

SELECT
    E.EmployeeName,
    E.Age,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Age > 25;


-- Display employees earning between 30000 and 45000

SELECT
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Salary BETWEEN 30000 AND 45000;


-- Display employees working in Pune or Hyderabad

SELECT
    E.EmployeeName,
    D.DepartmentName,
    D.Location
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE D.Location IN ('Pune', 'Hyderabad');


-- Display male employees with their department managers

SELECT
    E.EmployeeName,
    E.Gender,
    D.ManagerName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Gender = 'Male';


-- Display employees who joined after 2023

SELECT
    E.EmployeeName,
    E.JoiningDate,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.JoiningDate > '2023-12-31';


-- Display the highest-paid employees with department names

SELECT
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
ORDER BY E.Salary DESC;


--  LEFT JOIN QUERIES


-- Display all employees with their department locations

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.Location
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Display all employees with their department managers

SELECT
    E.EmployeeName,
    D.DepartmentName,
    D.ManagerName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Display employees who are not assigned to any department

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentID IS NULL;


-- Display all employees whose salary is below 40000

SELECT
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Salary < 40000;


-- Display all female employees with their department details

SELECT
    E.EmployeeName,
    E.Gender,
    D.DepartmentName,
    D.Location
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Gender = 'Female';


-- Display all employees with their joining dates and departments

SELECT
    E.EmployeeName,
    E.JoiningDate,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Display employees whose names start with 'S'

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.EmployeeName LIKE 'S%';


-- Display all employees sorted by joining date

SELECT
    E.EmployeeName,
    E.JoiningDate,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
ORDER BY E.JoiningDate DESC;


--  COMPARE INNER JOIN AND LEFT JOIN


-- Count employees with matching departments

SELECT
    COUNT(*) AS MatchingEmployees
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Count all employees using LEFT JOIN

SELECT
    COUNT(*) AS TotalEmployees
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;


-- Display employees belonging to Testing or Accounts

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employee AS E
INNER JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentName IN ('Testing', 'Accounts');


-- Display employees who are not working in Testing

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentName <> 'Testing'
   OR D.DepartmentID IS NULL;


-- Display employees earning above 45000 with department names

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Salary,
    D.DepartmentName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID
WHERE E.Salary > 45000;


-- Display complete employee and department information

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Age,
    E.Gender,
    E.Email,
    E.Salary,
    E.JoiningDate,
    D.DepartmentName,
    D.Location,
    D.ManagerName
FROM Employee AS E
LEFT JOIN Department AS D
ON E.DepartmentID = D.DepartmentID;
