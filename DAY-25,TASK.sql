
-- CREATE DATABASE
DROP DATABASE IF EXISTS Trigger_Practice;
CREATE DATABASE Trigger_Practice;
USE Trigger_Practice;

-- CREATE DEPARTMENT TABLE
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

-- CREATE EMPLOYEE TABLE
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Age INT,
    Salary DECIMAL(10,2),
    DepartmentID INT,
    IsActive TINYINT DEFAULT 1,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

-- CREATE AUDIT TABLE
CREATE TABLE Employee_Audit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    ActionType VARCHAR(20),
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    SalaryCategory VARCHAR(20),
    Details VARCHAR(255),
    ActionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- CREATE DEPARTMENT SUMMARY TABLE
CREATE TABLE DepartmentStats (
    DepartmentID INT PRIMARY KEY,
    EmployeeCount INT DEFAULT 0,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

-- INSERT DEPARTMENT DATA
INSERT INTO Department VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance');

-- INSERT INITIAL DEPARTMENT COUNTS
INSERT INTO DepartmentStats VALUES
(10, 0),
(20, 0),
(30, 0);

DELIMITER $$

-- 1. BEFORE INSERT TRIGGER
-- Validate employee data

CREATE TRIGGER before_employee_insert_validate
BEFORE INSERT ON Employee
FOR EACH ROW
BEGIN
    IF NEW.Age < 18 OR NEW.Age IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee age must be 18 or above';
    ELSEIF NEW.Salary <= 0 OR NEW.Salary IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary must be greater than zero';
    ELSEIF NEW.EmployeeName IS NULL OR TRIM(NEW.EmployeeName) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee name is required';
    END IF;
END$$

-- 2. MULTIPLE TRIGGERS
-- Normalize employee name
-- FOLLOWS controls trigger execution order

CREATE TRIGGER before_employee_insert_normalize
BEFORE INSERT ON Employee
FOR EACH ROW
FOLLOWS before_employee_insert_validate
BEGIN
    SET NEW.EmployeeName = TRIM(NEW.EmployeeName);
END$$

-- 3. AFTER INSERT TRIGGER
-- Audit logging + CASE + Department summary

CREATE TRIGGER after_employee_insert
AFTER INSERT ON Employee
FOR EACH ROW
BEGIN
    DECLARE v_salary_category VARCHAR(20);

    CASE
        WHEN NEW.Salary >= 50000 THEN
            SET v_salary_category = 'High Salary';
        WHEN NEW.Salary >= 25000 THEN
            SET v_salary_category = 'Medium Salary';
        ELSE
            SET v_salary_category = 'Low Salary';
    END CASE;

    INSERT INTO Employee_Audit
    (EmployeeID, ActionType, OldSalary, NewSalary,
     SalaryCategory, Details)
    VALUES
    (NEW.EmployeeID, 'INSERT', NULL, NEW.Salary,
     v_salary_category, 'New employee inserted');

    -- Update department employee count
    UPDATE DepartmentStats
    SET EmployeeCount = EmployeeCount + 1
    WHERE DepartmentID = NEW.DepartmentID;
END$$

-- 4. BEFORE UPDATE TRIGGER
-- Validate updated salary

CREATE TRIGGER before_employee_update
BEFORE UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF NEW.Salary <= 0 OR NEW.Salary IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Updated salary must be greater than zero';
    END IF;

    IF NEW.Age < 18 OR NEW.Age IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee age must be 18 or above';
    END IF;
END$$

-- 5. AFTER UPDATE TRIGGER
-- OLD vs NEW + IF ELSE + CASE + Audit

CREATE TRIGGER after_employee_update
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    DECLARE v_salary_category VARCHAR(20);
    DECLARE v_details VARCHAR(255);

    IF OLD.Salary <> NEW.Salary THEN
        SET v_details = CONCAT(
            'Salary changed from ',
            OLD.Salary,
            ' to ',
            NEW.Salary
        );
    ELSE
        SET v_details = 'Employee details updated';
    END IF;

    CASE
        WHEN NEW.Salary >= 50000 THEN
            SET v_salary_category = 'High Salary';
        WHEN NEW.Salary >= 25000 THEN
            SET v_salary_category = 'Medium Salary';
        ELSE
            SET v_salary_category = 'Low Salary';
    END CASE;

    INSERT INTO Employee_Audit
    (EmployeeID, ActionType, OldSalary, NewSalary,
     SalaryCategory, Details)
    VALUES
    (NEW.EmployeeID, 'UPDATE', OLD.Salary, NEW.Salary,
     v_salary_category, v_details);

    -- Update department counts if department changes
    IF OLD.DepartmentID <> NEW.DepartmentID THEN

        UPDATE DepartmentStats
        SET EmployeeCount = EmployeeCount - 1
        WHERE DepartmentID = OLD.DepartmentID;

        UPDATE DepartmentStats
        SET EmployeeCount = EmployeeCount + 1
        WHERE DepartmentID = NEW.DepartmentID;

    END IF;
END$$

-- 6. BEFORE DELETE TRIGGER
-- Prevent deletion of active employees

CREATE TRIGGER before_employee_delete
BEFORE DELETE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.IsActive = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Deactivate employee before deletion';
    END IF;
END$$

-- 7. AFTER DELETE TRIGGER
-- Store deleted employee history

CREATE TRIGGER after_employee_delete
AFTER DELETE ON Employee
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit
    (EmployeeID, ActionType, OldSalary, NewSalary,
     SalaryCategory, Details)
    VALUES
    (OLD.EmployeeID, 'DELETE', OLD.Salary, NULL,
     NULL, 'Employee deleted');

    -- Update department count
    UPDATE DepartmentStats
    SET EmployeeCount = EmployeeCount - 1
    WHERE DepartmentID = OLD.DepartmentID;
END$$

DELIMITER ;

-- INSERT EMPLOYEE RECORDS
INSERT INTO Employee VALUES
(101, 'Dinesh', 25, 30000, 10, 1),
(102, 'Karthik', 28, 55000, 10, 1),
(103, 'Meena', 24, 20000, 20, 0),
(104, 'Vikram', 30, 45000, 30, 1);

-- CHECK EMPLOYEE DATA
SELECT * FROM Employee;

-- CHECK INSERT AUDIT RECORDS
SELECT * FROM Employee_Audit;

-- CHECK DEPARTMENT COUNTS
SELECT * FROM DepartmentStats;

-- UPDATE EMPLOYEE SALARY
UPDATE Employee
SET Salary = 40000
WHERE EmployeeID = 101;

-- UPDATE EMPLOYEE DEPARTMENT
UPDATE Employee
SET DepartmentID = 20
WHERE EmployeeID = 102;

-- UPDATE EMPLOYEE NAME ONLY
UPDATE Employee
SET EmployeeName = 'Karthik Kumar'
WHERE EmployeeID = 102;

-- CHECK UPDATE AUDIT
SELECT * FROM Employee_Audit;

-- CHECK DEPARTMENT COUNTS AFTER UPDATE
SELECT * FROM DepartmentStats;

-- DELETE INACTIVE EMPLOYEE
DELETE FROM Employee
WHERE EmployeeID = 103;

-- CHECK DELETE AUDIT
SELECT * FROM Employee_Audit;

-- CHECK FINAL EMPLOYEE DATA
SELECT * FROM Employee;

-- CHECK FINAL DEPARTMENT COUNTS
SELECT * FROM DepartmentStats;

-- TRIGGER MANAGEMENT
SHOW TRIGGERS;

SHOW CREATE TRIGGER after_employee_update;

-- OPTIONAL: DROP A TRIGGER
-- DROP TRIGGER IF EXISTS after_employee_update;
