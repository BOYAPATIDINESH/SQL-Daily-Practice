--  CREATE NEW DATABASE --

CREATE DATABASE DAY7TASK;

USE DAY7TASK;

--  CREATE EMPLOYEE PRACTICE TABLE --

CREATE TABLE Employee_Practice
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    IsActive TINYINT(1) DEFAULT 1
);


-- INSERT 20 EMPLOYEE RECORDS --

INSERT INTO Employee_Practice
(EmployeeID, EmployeeName, Age, Gender, Email, Salary, JoiningDate, IsActive)
VALUES
(101, 'Dinesh', 21, 'Male', 'dinesh@gmail.com', 25000, '2025-01-10', 1),
(102, 'Rahul', 23, 'Male', 'rahul@gmail.com', 30000, '2024-06-15', 1),
(103, 'Priya', 22, 'Female', 'priya@gmail.com', 28000, '2025-03-20', 1),
(104, 'Arjun', 25, 'Male', 'arjun@gmail.com', 35000, '2023-08-12', 1),
(105, 'Sneha', 24, 'Female', 'sneha@gmail.com', 32000, '2024-02-18', 1),
(106, 'Kiran', 26, 'Male', 'kiran@gmail.com', 27000, '2023-11-05', 1),
(107, 'Anu', 23, 'Female', 'anu@gmail.com', 29000, '2025-04-10', 1),
(108, 'Vijay', 28, 'Male', 'vijay@gmail.com', 40000, '2022-07-22', 1),
(109, 'Kavya', 22, 'Female', 'kavya@gmail.com', 26000, '2025-02-14', 1),
(110, 'Suresh', 30, 'Male', 'suresh@gmail.com', 45000, '2021-05-19', 1),
(111, 'Meena', 27, 'Female', 'meena@gmail.com', 38000, '2022-09-25', 1),
(112, 'Ajay', 24, 'Male', 'ajay@gmail.com', 31000, '2024-10-11', 1),
(113, 'Pooja', 25, 'Female', 'pooja@gmail.com', 33000, '2023-12-01', 1),
(114, 'Ramesh', 29, 'Male', 'ramesh@gmail.com', 42000, '2022-04-16', 1),
(115, 'Divya', 23, 'Female', 'divya@gmail.com', 27500, '2025-05-21', 1),
(116, 'Manoj', 26, 'Male', 'manoj@gmail.com', 36000, '2023-06-30', 1),
(117, 'Swathi', 24, 'Female', 'swathi@gmail.com', 29500, '2024-08-17', 1),
(118, 'Naveen', 27, 'Male', 'naveen@gmail.com', 39000, '2022-10-09', 1),
(119, 'Harika', 22, 'Female', 'harika@gmail.com', 28500, '2025-06-05', 1),
(120, 'Karthik', 31, 'Male', 'karthik@gmail.com', 48000, '2021-03-15', 1);

-- DISPLAY ALL 20 EMPLOYEES --

SELECT *
FROM Employee_Practice
ORDER BY EmployeeID;

-- UPDATE ONE EMPLOYEE --

UPDATE Employee_Practice
SET Salary = 35000
WHERE EmployeeID = 101;

SELECT * FROM Employee_Practice
WHERE EmployeeID = 101;

-- UPDATE EMPLOYEE EMAIL --

UPDATE Employee_Practice
SET Email = 'rahul123@gmail.com'
WHERE EmployeeID = 102;

SELECT * FROM Employee_Practice
WHERE EmployeeID = 102;

-- UPDATE MULTIPLE COLUMNS --

UPDATE Employee_Practice
SET
    Age = 25,
    Salary = 40000,
    Email = 'priya2026@gmail.com'
WHERE EmployeeID = 103;

SELECT * FROM Employee_Practice
WHERE EmployeeID = 103;

-- UPDATE MULTIPLE EMPLOYEES --

UPDATE Employee_Practice
SET Salary = Salary + 2000
WHERE EmployeeID IN (106, 107, 108);

SELECT * FROM Employee_Practice;

-- SOFT DELETE --

UPDATE Employee_Practice
SET IsActive = 0
WHERE EmployeeID IN (104, 105);

-- DISPLAY ALL EMPLOYEES
SELECT * FROM Employee_Practice;

-- DISPLAY ACTIVE EMPLOYEES
SELECT * FROM Employee_Practice
WHERE IsActive = 1;

-- DISPLAY INACTIVE EMPLOYEES
SELECT * FROM Employee_Practice
WHERE IsActive = 0;

-- RESTORE SOFT DELETED RECORDS --

UPDATE Employee_Practice
SET IsActive = 1
WHERE EmployeeID = 104;

SELECT * FROM Employee_Practice
WHERE EmployeeID = 104;

-- HARD DELETE ONE EMPLOYEE --

DELETE FROM Employee_Practice
WHERE EmployeeID = 109;

SELECT * FROM Employee_Practice;

-- HARD DELETE MULTIPLE EMPLOYEES --

DELETE FROM Employee_Practice
WHERE EmployeeID IN (110, 111);

SELECT * FROM Employee_Practice;

--  TRANSACTION AND ROLLBACK --

START TRANSACTION;

UPDATE Employee_Practice
SET Salary = 60000
WHERE EmployeeID = 112;

SELECT * FROM Employee_Practice
WHERE EmployeeID = 112;

ROLLBACK;

-- CHECK ORIGINAL SALARY
SELECT * FROM Employee_Practice
WHERE EmployeeID = 112;

-- FINAL DISPLAY --

SELECT *
FROM Employee_Practice
ORDER BY EmployeeID;
