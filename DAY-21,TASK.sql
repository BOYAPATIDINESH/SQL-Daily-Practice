
USE Index_Practice;

-- DROP TABLE IF IT EXISTS
DROP TABLE IF EXISTS Employees;

-- CREATE EMPLOYEE TABLE
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    City VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE
);

-- INSERT 20 SAMPLE EMPLOYEE RECORDS
INSERT INTO Employees VALUES
(1, 'Arjun Kumar', 'IT', 'Hyderabad', 55000, '2022-01-15'),
(2, 'Priya Sharma', 'HR', 'Bangalore', 45000, '2021-03-20'),
(3, 'Rahul Reddy', 'Finance', 'Chennai', 60000, '2020-06-10'),
(4, 'Sneha Rao', 'Marketing', 'Mumbai', 48000, '2023-02-12'),
(5, 'Kiran Kumar', 'Sales', 'Delhi', 52000, '2021-08-18'),
(6, 'Ananya Das', 'IT', 'Hyderabad', 75000, '2019-05-25'),
(7, 'Vikram Singh', 'HR', 'Pune', 42000, '2022-11-30'),
(8, 'Meena Reddy', 'Finance', 'Hyderabad', 65000, '2020-09-14'),
(9, 'Rohit Verma', 'IT', 'Bangalore', 80000, '2018-04-05'),
(10, 'Divya Nair', 'Marketing', 'Chennai', 47000, '2023-07-19'),
(11, 'Suresh Babu', 'Sales', 'Mumbai', 58000, '2021-12-01'),
(12, 'Pooja Patel', 'HR', 'Delhi', 44000, '2022-04-22'),
(13, 'Manoj Kumar', 'IT', 'Pune', 70000, '2019-10-11'),
(14, 'Kavya Reddy', 'Finance', 'Bangalore', 62000, '2020-02-28'),
(15, 'Naveen Rao', 'Sales', 'Hyderabad', 53000, '2023-01-09'),
(16, 'Swathi Das', 'Marketing', 'Mumbai', 49000, '2022-06-17'),
(17, 'Ajay Sharma', 'IT', 'Chennai', 85000, '2017-08-23'),
(18, 'Neha Singh', 'HR', 'Pune', 46000, '2021-09-16'),
(19, 'Ramesh Babu', 'Finance', 'Delhi', 67000, '2018-12-07'),
(20, 'Lakshmi Rao', 'Sales', 'Bangalore', 56000, '2023-05-13');

-- INSERT ADDITIONAL RECORDS USING A RECURSIVE CTE
INSERT INTO Employees
(EmployeeID, EmployeeName, Department, City, Salary, JoiningDate)
WITH RECURSIVE EmployeeNumbers AS
(
    SELECT 21 AS ID

    UNION ALL

    SELECT ID + 1
    FROM EmployeeNumbers
    WHERE ID < 1000
)
SELECT
    ID,
    CONCAT('Employee_', ID),
    CASE
        WHEN ID % 5 = 0 THEN 'IT'
        WHEN ID % 5 = 1 THEN 'HR'
        WHEN ID % 5 = 2 THEN 'Finance'
        WHEN ID % 5 = 3 THEN 'Sales'
        ELSE 'Marketing'
    END,
    CASE
        WHEN ID % 4 = 0 THEN 'Hyderabad'
        WHEN ID % 4 = 1 THEN 'Bangalore'
        WHEN ID % 4 = 2 THEN 'Chennai'
        ELSE 'Mumbai'
    END,
    30000 + (ID % 10) * 5000,
    DATE_ADD('2020-01-01', INTERVAL (ID % 1500) DAY)
FROM EmployeeNumbers;

-- CHECK TOTAL EMPLOYEE RECORDS
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 1. SEARCH WITHOUT INDEX
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- CHECK QUERY PERFORMANCE WITHOUT INDEX
EXPLAIN
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- 2. CREATE INDEX ON EMPLOYEE NAME
CREATE INDEX idx_employee_name
ON Employees(EmployeeName);

-- 3. SEARCH WITH INDEX
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- CHECK QUERY PERFORMANCE WITH INDEX
EXPLAIN
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- 4. CREATE INDEX ON DEPARTMENT
CREATE INDEX idx_employee_department
ON Employees(Department);

-- SEARCH USING DEPARTMENT INDEX
SELECT *
FROM Employees
WHERE Department = 'IT';

-- CHECK DEPARTMENT INDEX
EXPLAIN
SELECT *
FROM Employees
WHERE Department = 'IT';

-- 5. CREATE INDEX ON SALARY
CREATE INDEX idx_employee_salary
ON Employees(Salary);

-- SEARCH USING SALARY INDEX
SELECT *
FROM Employees
WHERE Salary > 70000;

-- CHECK SALARY INDEX
EXPLAIN
SELECT *
FROM Employees
WHERE Salary > 70000;

-- 6. CHECK ALL AVAILABLE INDEXES
SHOW INDEX FROM Employees;

-- 7. REMOVE EMPLOYEE NAME INDEX
DROP INDEX idx_employee_name
ON Employees;

-- CHECK INDEX AFTER DELETION
SHOW INDEX FROM Employees;

-- 8. SEARCH AGAIN WITHOUT EMPLOYEE NAME INDEX
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- CHECK QUERY EXECUTION AGAIN
EXPLAIN
SELECT *
FROM Employees
WHERE EmployeeName = 'Employee_500';

-- 9. SEARCH USING MULTIPLE CONDITIONS
SELECT *
FROM Employees
WHERE Department = 'IT'
AND City = 'Hyderabad';

-- CHECK QUERY EXECUTION
EXPLAIN
SELECT *
FROM Employees
WHERE Department = 'IT'
AND City = 'Hyderabad';

-- 10. DISPLAY ALL EMPLOYEES
SELECT *
FROM Employees
ORDER BY EmployeeID;
