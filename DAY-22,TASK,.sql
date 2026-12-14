
USE company_db;

CREATE TABLE employees (
    emp_id     INT AUTO_INCREMENT PRIMARY KEY,
    emp_name   VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(50)  NOT NULL DEFAULT 'General',
    salary     DECIMAL(10,2) NOT NULL CHECK (salary > 0)
);

INSERT INTO employees (emp_name, email, department, salary) VALUES
('Asha Rao',   'asha@example.com',  'IT',      55000),
('Ravi Kumar', 'ravi@example.com',  'HR',      45000),
('Meena Iyer', 'meena@example.com', 'Finance', 65000);

SELECT * FROM employees;  


-- 1. BASIC PROCEDURE
DELIMITER $$
CREATE PROCEDURE sp_hello()
BEGIN
    SELECT 'Hello from a stored procedure!' AS message;
END$$
DELIMITER ;

CALL sp_hello();           


-- 2. CREATE (INSERT)
DELIMITER $$
CREATE PROCEDURE sp_create_employee(
    IN p_name   VARCHAR(100),
    IN p_email  VARCHAR(100),
    IN p_dept   VARCHAR(50),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    INSERT INTO employees (emp_name, email, department, salary)
    VALUES (p_name, p_email, p_dept, p_salary);

    SELECT 'Employee created' AS result, LAST_INSERT_ID() AS new_emp_id;
END$$
DELIMITER ;

CALL sp_create_employee('Neha Singh', 'neha@example.com', 'IT', 50000);
SELECT * FROM employees;   


-- 3. READ ONE (SELECT by id)
DELIMITER $$
CREATE PROCEDURE sp_get_employee(IN p_id INT)
BEGIN
    SELECT * FROM employees WHERE emp_id = p_id;
END$$
DELIMITER ;

CALL sp_get_employee(1); 


-- 4. READ ALL (optional department filter)
DELIMITER $$
CREATE PROCEDURE sp_list_employees(IN p_dept VARCHAR(50))
BEGIN
    SELECT * FROM employees
    WHERE p_dept IS NULL OR department = p_dept
    ORDER BY emp_id;
END$$
DELIMITER ;

CALL sp_list_employees(NULL);   
CALL sp_list_employees('IT');   


-- 5. UPDATE
DELIMITER $$
CREATE PROCEDURE sp_update_employee(
    IN p_id     INT,
    IN p_name   VARCHAR(100),
    IN p_dept   VARCHAR(50),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    UPDATE employees
    SET emp_name = p_name, department = p_dept, salary = p_salary
    WHERE emp_id = p_id;

    SELECT ROW_COUNT() AS rows_updated;
END$$
DELIMITER ;

CALL sp_update_employee(2, 'Ravi Kumar', 'Finance', 48000);
CALL sp_get_employee(2);   


-- 6. DELETE
DELIMITER $$
CREATE PROCEDURE sp_delete_employee(IN p_id INT)
BEGIN
    DELETE FROM employees WHERE emp_id = p_id;
    SELECT ROW_COUNT() AS rows_deleted;
END$$
DELIMITER ;

CALL sp_delete_employee(4);
CALL sp_list_employees(NULL);   


-- 7. IN PARAMETER (value goes in)
DELIMITER $$
CREATE PROCEDURE sp_in_demo(IN p_dept VARCHAR(50))
BEGIN
    SELECT COUNT(*) AS employees_in_department
    FROM employees WHERE department = p_dept;
END$$
DELIMITER ;

CALL sp_in_demo('IT');         


-- 8. OUT PARAMETER (value comes back)
DELIMITER $$
CREATE PROCEDURE sp_out_demo(IN p_dept VARCHAR(50), OUT p_total DECIMAL(12,2))
BEGIN
    SELECT SUM(salary) INTO p_total
    FROM employees WHERE department = p_dept;
END$$
DELIMITER ;

CALL sp_out_demo('Finance', @total);
SELECT @total AS total_finance_salary;   


-- 9. INOUT PARAMETER (goes in, changes, comes back)
DELIMITER $$
CREATE PROCEDURE sp_inout_demo(IN p_percent DECIMAL(5,2), INOUT p_salary DECIMAL(10,2))
BEGIN
    SET p_salary = p_salary + (p_salary * p_percent / 100);
END$$
DELIMITER ;

SET @sal = 50000;
CALL sp_inout_demo(10, @sal);
SELECT @sal AS salary_after_10_percent_raise;   


-- 10. IF-ELSE
DELIMITER $$
CREATE PROCEDURE sp_salary_grade(IN p_id INT)
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT salary INTO v_salary FROM employees WHERE emp_id = p_id;

    IF v_salary >= 60000 THEN
        SELECT v_salary AS salary, 'HIGH' AS grade;
    ELSEIF v_salary >= 40000 THEN
        SELECT v_salary AS salary, 'MEDIUM' AS grade;
    ELSE
        SELECT v_salary AS salary, 'LOW' AS grade;
    END IF;
END$$
DELIMITER ;

CALL sp_salary_grade(3);   
CALL sp_salary_grade(1);   


-- 11. DECLARE VARIABLES
DELIMITER $$
CREATE PROCEDURE sp_declare_demo()
BEGIN
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_max   DECIMAL(10,2);
    DECLARE v_avg   DECIMAL(10,2);

    SELECT COUNT(*), MAX(salary), AVG(salary)
    INTO v_count, v_max, v_avg
    FROM employees;

    SELECT v_count AS total_employees, v_max AS highest_salary, v_avg AS average_salary;
END$$
DELIMITER ;

CALL sp_declare_demo();    


-- 12. WHILE LOOP
DELIMITER $$
CREATE PROCEDURE sp_add_sample_employees(IN p_count INT)
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= p_count DO
        INSERT INTO employees (emp_name, email, department, salary)
        VALUES (CONCAT('Sample', i),
                CONCAT('sample', i, '@example.com'),
                'IT',
                30000 + (i * 1000));
        SET i = i + 1;
    END WHILE;

    SELECT CONCAT(p_count, ' employees inserted') AS result;
END$$
DELIMITER ;

CALL sp_add_sample_employees(3);
SELECT * FROM employees;   -- Output: Sample1, Sample2, Sample3 added


-- 13. ERROR HANDLING
DELIMITER $$
CREATE PROCEDURE sp_safe_create_employee(
    IN p_name   VARCHAR(100),
    IN p_email  VARCHAR(100),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    DECLARE v_status VARCHAR(100) DEFAULT 'SUCCESS';

    -- duplicate email
    DECLARE CONTINUE HANDLER FOR 1062
        SET v_status = 'ERROR: email already exists';

    -- any other SQL error (for example the CHECK on salary)
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SET v_status = 'ERROR: insert failed';

    INSERT INTO employees (emp_name, email, salary)
    VALUES (p_name, p_email, p_salary);

    SELECT v_status AS status;
END$$
DELIMITER ;

CALL sp_safe_create_employee('Test', 'test@example.com', 40000);   -- Output: SUCCESS
CALL sp_safe_create_employee('Test', 'test@example.com', 40000);   -- Output: ERROR: email already exists
CALL sp_safe_create_employee('Bad',  'bad@example.com', -5);       -- Output: ERROR: insert failed


-- 14. TRANSACTION (commit and rollback)
DELIMITER $$
CREATE PROCEDURE sp_transfer_salary(
    IN p_from_id INT,
    IN p_to_id   INT,
    IN p_amount  DECIMAL(10,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Failed - rolled back, nothing changed' AS result;
    END;

    START TRANSACTION;
    UPDATE employees SET salary = salary - p_amount WHERE emp_id = p_from_id;
    UPDATE employees SET salary = salary + p_amount WHERE emp_id = p_to_id;
    COMMIT;

    SELECT 'Success - committed' AS result;
END$$
DELIMITER ;

SELECT emp_id, emp_name, salary FROM employees WHERE emp_id IN (1, 2);   -- before

CALL sp_transfer_salary(1, 2, 5000);                                    -- works
SELECT emp_id, emp_name, salary FROM employees WHERE emp_id IN (1, 2);   -- after: 50000, 53000

CALL sp_transfer_salary(1, 2, 999999);                                  -- fails (salary would be negative)
SELECT emp_id, emp_name, salary FROM employees WHERE emp_id IN (1, 2);   -- unchanged: 50000, 53000


-- 15. STORED FUNCTION
-- If you get a "binary logging" error, run this once as admin:
-- SET GLOBAL log_bin_trust_function_creators = 1;
DELIMITER $$
CREATE FUNCTION fn_annual_salary(p_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_salary DECIMAL(10,2);
    SELECT salary INTO v_salary FROM employees WHERE emp_id = p_id;
    RETURN v_salary * 12;
END$$
DELIMITER ;

SELECT fn_annual_salary(1) AS annual_salary_of_emp_1;                          -- Output: 600000.00
SELECT emp_name, salary, fn_annual_salary(emp_id) AS annual_salary FROM employees;


-- 16. PROCEDURE MANAGEMENT
SHOW PROCEDURE STATUS WHERE Db = 'company_db';   -- Output: list of procedures
SHOW FUNCTION STATUS  WHERE Db = 'company_db';   -- Output: list of functions
SHOW CREATE PROCEDURE sp_hello;                  -- Output: the code of sp_hello

DROP PROCEDURE IF EXISTS sp_hello;
SHOW PROCEDURE STATUS WHERE Db = 'company_db' AND Name = 'sp_hello';   -- Output: empty (deleted)


-- 17. SQL SECURITY
DELIMITER $$
CREATE PROCEDURE sp_count_employees()
SQL SECURITY INVOKER
BEGIN
    SELECT COUNT(*) AS total_employees FROM employees;
END$$
DELIMITER ;

CALL sp_count_employees();
SHOW CREATE PROCEDURE sp_count_employees;   -- shows SQL SECURITY INVOKER

-- DEFINER = runs with the creator's privileges (default)
-- INVOKER = runs with the caller's privileges
-- Optional, run as admin to try it:
-- CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'StrongPass#123';
-- GRANT EXECUTE ON PROCEDURE company_db.sp_count_employees TO 'app_user'@'localhost';
-- SHOW GRANTS FOR 'app_user'@'localhost';
-- REVOKE EXECUTE ON PROCEDURE company_db.sp_count_employees FROM 'app_user'@'localhost';