--  CREATE DATABASE --
CREATE DATABASE IF NOT EXISTS EMPLOYEE_FUNCTIONS_DB;

--  SELECT DATABASE --
USE EMPLOYEE_FUNCTIONS_DB;

--  CREATE EMPLOYEE TABLE --
CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DOB DATE,
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    BonusPercentage DECIMAL(5,2)
);


--  INSERT 20 EMPLOYEE RECORDS --
INSERT INTO Employee VALUES
(101, 'Dinesh', '2004-05-15', 25000.75, '2025-01-10', 10.00),
(102, 'Rahul', '2002-08-20', 32000.50, '2023-06-15', 12.00),
(103, 'Priya', '2003-03-12', 28000.25, '2024-03-20', 10.00),
(104, 'Arjun', '2001-11-25', 45000.80, '2022-01-05', 15.00),
(105, 'Sneha', '2000-07-18', 38000.60, '2021-07-12', 12.00),
(106, 'Kiran', '1999-02-10', 52000.45, '2020-02-10', 15.00),
(107, 'Pavan', '2002-12-05', 30000.90, '2023-09-01', 10.00),
(108, 'Anjali', '2001-04-22', 41000.35, '2022-05-18', 12.00),
(109, 'Vikram', '1998-09-14', 60000.75, '2019-04-15', 20.00),
(110, 'Swathi', '2003-06-30', 27000.40, '2024-08-10', 10.00),
(111, 'Manoj', '1997-01-16', 65000.55, '2018-01-20', 20.00),
(112, 'Divya', '2000-10-08', 39000.65, '2021-11-15', 12.00),
(113, 'Suresh', '1996-05-19', 72000.85, '2017-06-01', 20.00),
(114, 'Keerthi', '2002-02-28', 31000.25, '2023-04-12', 10.00),
(115, 'Naveen', '1999-08-11', 48000.95, '2020-09-05', 15.00),
(116, 'Harika', '2001-12-17', 36000.70, '2022-12-01', 12.00),
(117, 'Rohit', '1998-03-09', 55000.50, '2019-08-20', 15.00),
(118, 'Meena', '2003-09-23', 29000.80, '2024-06-10', 10.00),
(119, 'Ajay', '1995-07-07', 80000.90, '2016-03-15', 20.00),
(120, 'Lakshmi', '2000-11-29', 43000.60, '2021-05-25', 15.00);


-- BASIC DISPLAY --

--  DISPLAY ALL EMPLOYEE RECORDS --
SELECT * FROM Employee;

-- NUMERIC FUNCTIONS --

--  ROUND() --
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary, 2) AS RoundedSalary
FROM Employee;


--  CEIL() --
SELECT
    EmployeeName,
    Salary,
    CEIL(Salary) AS CeilingSalary
FROM Employee;


-- FLOOR() --
SELECT
    EmployeeName,
    Salary,
    FLOOR(Salary) AS FloorSalary
FROM Employee;


--  ABS() --
SELECT
    ABS(-5000) AS PositiveValue;


-- MOD() --
SELECT
    EmployeeID,
    MOD(EmployeeID, 2) AS Remainder
FROM Employee;


-- POWER() --
SELECT
    POWER(2, 3) AS PowerResult;


-- SQRT() --
SELECT
    SQRT(144) AS SquareRoot;


--  TRUNCATE() --
SELECT
    EmployeeName,
    Salary,
    TRUNCATE(Salary, 1) AS TruncatedSalary
FROM Employee;


--  FORMAT() --
SELECT
    EmployeeName,
    Salary,
    FORMAT(Salary, 2) AS FormattedSalary
FROM Employee;


--  CALCULATE 10% BONUS --
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary * 10 / 100, 2) AS BonusAmount
FROM Employee;


--  CALCULATE ANNUAL SALARY --
SELECT
    EmployeeName,
    Salary,
    Salary * 12 AS AnnualSalary
FROM Employee;


--  CALCULATE 15% SALARY INCREMENT --
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary * 1.15, 2) AS IncreasedSalary
FROM Employee;


--  CALCULATE 10% TAX --
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary * 10 / 100, 2) AS TaxAmount
FROM Employee;


--  CALCULATE NET SALARY AFTER TAX --
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary * 0.90, 2) AS NetSalary
FROM Employee;

-- DATE FUNCTIONS --

--  CURDATE() --
SELECT
    CURDATE() AS TodayDate;


--  NOW() --
SELECT
    NOW() AS CurrentDateTime;


--  YEAR() --
SELECT
    EmployeeName,
    DOB,
    YEAR(DOB) AS BirthYear
FROM Employee;


--  MONTH() --
SELECT
    EmployeeName,
    DOB,
    MONTH(DOB) AS BirthMonth
FROM Employee;


--  DAY() --
SELECT
    EmployeeName,
    DOB,
    DAY(DOB) AS BirthDay
FROM Employee;


-- DATEDIFF() --
SELECT
    EmployeeName,
    DOB,
    DATEDIFF(CURDATE(), DOB) AS DaysLived
FROM Employee;


-- TIMESTAMPDIFF() --
SELECT
    EmployeeName,
    DOB,
    TIMESTAMPDIFF(YEAR, DOB, CURDATE()) AS Age
FROM Employee;


-- CALCULATE WORK EXPERIENCE IN YEARS --
SELECT
    EmployeeName,
    JoiningDate,
    TIMESTAMPDIFF(YEAR, JoiningDate, CURDATE()) AS ExperienceYears
FROM Employee;


-- CALCULATE WORK EXPERIENCE IN MONTHS --
SELECT
    EmployeeName,
    JoiningDate,
    TIMESTAMPDIFF(MONTH, JoiningDate, CURDATE()) AS ExperienceMonths
FROM Employee;


--  DATE_ADD() - ADD 1 YEAR TO JOINING DATE --
SELECT
    EmployeeName,
    JoiningDate,
    DATE_ADD(JoiningDate, INTERVAL 1 YEAR) AS OneYearLater
FROM Employee;


-- DATE_SUB() - SUBTRACT 1 YEAR FROM JOINING DATE --
SELECT
    EmployeeName,
    JoiningDate,
    DATE_SUB(JoiningDate, INTERVAL 1 YEAR) AS OneYearEarlier
FROM Employee;


--  LAST_DAY() - FIND LAST DAY OF DOB MONTH --
SELECT
    EmployeeName,
    DOB,
    LAST_DAY(DOB) AS LastDayOfBirthMonth
FROM Employee;


--  EXTRACT() - EXTRACT MONTH FROM JOINING DATE --
SELECT
    EmployeeName,
    JoiningDate,
    EXTRACT(MONTH FROM JoiningDate) AS JoiningMonth
FROM Employee;
