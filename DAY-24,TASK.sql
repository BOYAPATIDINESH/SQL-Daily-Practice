
-- CREATE DATABASE
DROP DATABASE IF EXISTS Function_Practice;
CREATE DATABASE Function_Practice;

USE Function_Practice;

-- DROP TABLES
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

-- CREATE DEPARTMENT TABLE
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- CREATE EMPLOYEE TABLE
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

-- INSERT DEPARTMENT DATA
INSERT INTO Department VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Sales');

-- INSERT EMPLOYEE DATA
INSERT INTO Employee VALUES
(1, 'Dinesh', 30000, '2022-01-10', 101),
(2, 'Kiran', 40000, '2021-05-15', 101),
(3, 'Meena', 35000, '2023-03-20', 102),
(4, 'Rahul', 45000, '2020-07-12', 102),
(5, 'Priya', 50000, '2019-08-25', 103),
(6, 'Arjun', 55000, '2021-11-18', 103),
(7, 'Sneha', 25000, '2024-02-10', 104),
(8, 'Ravi', 30000, '2022-06-05', 104);

-- VIEW TABLE DATA
SELECT * FROM Department;
SELECT * FROM Employee;

DELIMITER //

-- 1. NO PARAMETER FUNCTION
-- Returns total employee count

CREATE FUNCTION get_total_employees()
RETURNS INT
DETERMINISTIC
NO SQL
BEGIN
    RETURN 8;
END //

-- 2. SINGLE PARAMETER FUNCTION
-- Returns department-wise salary total

CREATE FUNCTION get_dept_salary(dept_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE total_salary DECIMAL(10,2);

    SELECT SUM(Salary)
    INTO total_salary
    FROM Employee
    WHERE DepartmentID = dept_id;

    RETURN IFNULL(total_salary, 0);
END //

-- 3. MULTIPLE PARAMETER FUNCTION
-- Calculates salary with bonus percentage

CREATE FUNCTION calculate_bonus(
    salary DECIMAL(10,2),
    bonus_percent DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL
BEGIN
    RETURN salary + (salary * bonus_percent / 100);
END //

-- 4. SET STATEMENT
-- Adds two numbers

CREATE FUNCTION add_numbers(a INT, b INT)
RETURNS INT
DETERMINISTIC
NO SQL
BEGIN
    DECLARE result INT;

    SET result = a + b;

    RETURN result;
END //

-- 5. IF ELSE FUNCTION
-- Checks salary category

CREATE FUNCTION salary_category(salary DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
    IF salary >= 50000 THEN
        RETURN 'High Salary';
    ELSE
        RETURN 'Low Salary';
    END IF;
END //

-- 6. CASE FUNCTION
-- Returns employee grade

CREATE FUNCTION employee_grade(salary DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
    RETURN CASE
        WHEN salary >= 50000 THEN 'Grade A'
        WHEN salary >= 35000 THEN 'Grade B'
        ELSE 'Grade C'
    END;
END //

-- 7. NESTED IF FUNCTION
-- Checks employee salary level

CREATE FUNCTION salary_level(salary DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
    IF salary >= 50000 THEN
        IF salary >= 80000 THEN
            RETURN 'Excellent';
        ELSE
            RETURN 'Good';
        END IF;
    ELSE
        RETURN 'Average';
    END IF;
END //

-- 8. STRING FUNCTION
-- Converts employee name to uppercase

CREATE FUNCTION employee_upper(emp_name VARCHAR(50))
RETURNS VARCHAR(50)
DETERMINISTIC
NO SQL
BEGIN
    RETURN UPPER(emp_name);
END //

-- 9. DATE FUNCTION
-- Calculates employee experience in years

CREATE FUNCTION employee_experience(join_date DATE)
RETURNS INT
NOT DETERMINISTIC
NO SQL
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, join_date, CURDATE());
END //

-- 10. SELECT INTO AND NULL HANDLING
-- Returns salary, or zero if employee does not exist

CREATE FUNCTION get_employee_salary(emp_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE emp_salary DECIMAL(10,2);

    SELECT Salary
    INTO emp_salary
    FROM Employee
    WHERE EmployeeID = emp_id;

    RETURN COALESCE(emp_salary, 0);
END //

DELIMITER ;

-- CALL FUNCTIONS USING SELECT

-- 1. No parameter
SELECT get_total_employees() AS TotalEmployees;

-- 2. Department-wise salary
SELECT get_dept_salary(101) AS IT_TotalSalary;
SELECT get_dept_salary(102) AS HR_TotalSalary;
SELECT get_dept_salary(103) AS Finance_TotalSalary;
SELECT get_dept_salary(104) AS Sales_TotalSalary;

-- 3. Multiple parameters
SELECT calculate_bonus(30000, 10) AS SalaryWithBonus;

-- 4. SET statement
SELECT add_numbers(100, 200) AS Total;

-- 5. IF ELSE
SELECT salary_category(60000) AS SalaryCategory;

-- 6. CASE
SELECT employee_grade(40000) AS EmployeeGrade;

-- 7. Nested IF
SELECT salary_level(75000) AS SalaryLevel;

-- 8. String function
SELECT employee_upper('dinesh') AS UppercaseName;

-- 9. Date function
SELECT employee_experience('2022-01-10') AS ExperienceYears;

-- 10. NULL handling
SELECT get_employee_salary(1) AS EmployeeSalary;
SELECT get_employee_salary(100) AS MissingEmployeeSalary;

-- USE FUNCTIONS WITH EMPLOYEE TABLE
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    DepartmentID,
    get_dept_salary(DepartmentID) AS DepartmentTotalSalary,
    salary_category(Salary) AS SalaryCategory,
    employee_grade(Salary) AS EmployeeGrade
FROM Employee;

-- FUNCTION MANAGEMENT

-- VIEW ALL FUNCTIONS
SHOW FUNCTION STATUS
WHERE Db = 'Function_Practice';

-- VIEW FUNCTION DEFINITION
SHOW CREATE FUNCTION get_dept_salary;

-- DROP A FUNCTION (Execute separately when needed)
-- DROP FUNCTION get_dept_salary;

-- STORED PROCEDURE COMPARISON
DELIMITER //

CREATE PROCEDURE get_employee_details()
BEGIN
    SELECT * FROM Employee;
END //

DELIMITER ;

-- CALL STORED PROCEDURE
CALL get_employee_details();

-- DROP PROCEDURE (Execute separately when needed)
-- DROP PROCEDURE get_employee_details;
