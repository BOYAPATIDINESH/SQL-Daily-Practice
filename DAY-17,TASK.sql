-- Nested Subqueries + EXISTS : Employee Stats Filtering (MySQL)

CREATE DATABASE IF NOT EXISTS subquery_practice;
USE subquery_practice;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(50) NOT NULL,
    dept_id    INT,              -- nullable on purpose (Divya has no department)
    salary     INT NOT NULL,
    manager_id INT               -- NULL = top-level manager
);

CREATE TABLE projects (
    project_id   INT PRIMARY KEY,
    project_name VARCHAR(50) NOT NULL
);

CREATE TABLE employee_projects (
    emp_id     INT,              -- nullable on purpose (for the NOT IN trap)
    project_id INT
);

INSERT INTO departments VALUES
(1,'HR'),(2,'IT'),(3,'Sales'),(4,'Finance'),(5,'Marketing');  -- Finance has no employees

INSERT INTO employees VALUES
(1,'Asha',2,95000,NULL),
(2,'Ravi',2,78000,1),
(3,'Meena',2,62000,1),
(4,'Vikram',2,88000,1),
(5,'Kiran',1,52000,NULL),
(6,'Sunil',1,47000,5),
(7,'Anita',1,50000,5),
(8,'Priya',3,72000,NULL),
(9,'Arjun',3,55000,8),
(10,'Neha',3,67000,8),
(11,'Rohan',3,67000,8),
(12,'Divya',NULL,40000,NULL),
(13,'Suresh',5,58000,NULL),
(14,'Lakshmi',5,61000,13),
(15,'Manoj',5,49000,13),
(16,'Pooja',2,71000,1),
(17,'Karthik',2,62000,2),
(18,'Sneha',3,48000,8),
(19,'Imran',1,53000,5),
(20,'Tara',5,61000,13);

INSERT INTO projects VALUES (1,'Apollo'),(2,'Zephyr'),(3,'Orion'),(4,'Atlas');  -- Atlas has no one

INSERT INTO employee_projects VALUES
(1,1),(2,1),(2,2),(4,1),(4,3),(8,2),(9,3),(10,2),(10,1),(14,3),(16,1),(19,2);

-- Q1. Employees earning MORE than the company average
-- Concept: scalar subquery

SELECT emp_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY emp_id;

-- Q2. Employees earning LESS than the company average
-- Concept: scalar subquery

SELECT emp_name, salary
FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees)
ORDER BY emp_id;

-- Q3. Employee(s) with the highest salary
-- Concept: scalar subquery with MAX

SELECT emp_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Q4. Second highest salary
-- Concept: nested subquery (2 levels)
 
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Q5. Employees earning MORE than the average of their OWN department
-- Concept: correlated subquery

SELECT e.emp_name, e.dept_id, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.dept_id = e.dept_id          -- correlation
)
ORDER BY e.emp_id;

-- Q6. Highest-paid employee in EACH department
-- Concept: correlated subquery with MAX

SELECT e.emp_name, e.dept_id, e.salary
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.dept_id = e.dept_id
)
ORDER BY e.dept_id;

-- Q7. Employees in departments that have MORE THAN 4 people
-- Concept: IN + GROUP BY ... HAVING

SELECT emp_name, dept_id
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
    HAVING COUNT(*) > 4
)
ORDER BY emp_id;

-- Q8. Departments whose AVERAGE salary is above the company average
-- Concept: derived table + scalar subquery
 
SELECT d.dept_name, ROUND(t.avg_sal, 2) AS avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_sal
    FROM employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS t                                    -- derived table needs an alias
JOIN departments d ON d.dept_id = t.dept_id
WHERE t.avg_sal > (SELECT AVG(salary) FROM employees)
ORDER BY d.dept_id;

-- Q9. Departments with at least one employee earning over 80,000
-- Concept: EXISTS
 
SELECT d.dept_id, d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
      AND e.salary > 80000
);

-- Q10. Departments that have NO employees
-- Concept: NOT EXISTS
 
SELECT d.dept_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
);

-- Q11. Employees NOT assigned to any project
-- Concept: NOT EXISTS
 
SELECT e.emp_id, e.emp_name
FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_projects ep
    WHERE ep.emp_id = e.emp_id
)
ORDER BY e.emp_id;

-- Q12. Departments that have at least one employee working on 'Apollo'
-- Concept: nested EXISTS (EXISTS inside EXISTS)
 
SELECT d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
      AND EXISTS (
          SELECT 1
          FROM employee_projects ep
          JOIN projects p ON p.project_id = ep.project_id
          WHERE ep.emp_id = e.emp_id
            AND p.project_name = 'Apollo'
      )
)
ORDER BY d.dept_id;

-- Q13. Employees working on MORE THAN ONE project
-- Concept: correlated subquery with COUNT
 
SELECT e.emp_name
FROM employees e
WHERE (
    SELECT COUNT(*)
    FROM employee_projects ep
    WHERE ep.emp_id = e.emp_id
) > 1
ORDER BY e.emp_id;

-- Q14. Employees who are managers (someone reports to them)
-- Concept: EXISTS on the same table (self-reference)
 
SELECT e.emp_id, e.emp_name
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM employees sub
    WHERE sub.manager_id = e.emp_id
)
ORDER BY e.emp_id;

-- Q15. Employees who are NOT managers
-- Concept: NOT EXISTS on the same table

SELECT e.emp_id, e.emp_name
FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM employees sub
    WHERE sub.manager_id = e.emp_id
)
ORDER BY e.emp_id;

-- Q16. Departments where EVERY employee earns more than 48,000
-- Concept: NOT EXISTS = 'for all' logic

SELECT d.dept_name
FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id)      -- has employees
  AND NOT EXISTS (
      SELECT 1
      FROM employees e
      WHERE e.dept_id = d.dept_id
        AND e.salary <= 48000                                              -- nobody breaks the rule
  )
ORDER BY d.dept_id;

-- Q17. Employees earning more than the average of the department with the HIGHEST average
-- Concept: nested subquery (3 levels)
 
SELECT emp_name, salary
FROM employees
WHERE salary > (                                 -- Level 1: average of that department
    SELECT AVG(salary)
    FROM employees
    WHERE dept_id = (                            -- Level 2: pick that department
        SELECT dept_id                           -- Level 3 (innermost): rank departments
        FROM employees
        WHERE dept_id IS NOT NULL
        GROUP BY dept_id
        ORDER BY AVG(salary) DESC
        LIMIT 1
    )
)
ORDER BY emp_id;

-- Q18. Employees in the SAME department as the highest-paid employee
-- Concept: nested subquery (3 levels)
SELECT emp_name, dept_id, salary
FROM employees
WHERE dept_id = (
    SELECT dept_id
    FROM employees
    WHERE salary = (SELECT MAX(salary) FROM employees)
)
ORDER BY emp_id;

-- Q19. Employees earning MORE than EVERY Sales employee
-- Concept: ALL operator
 
SELECT emp_name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE dept_id = 3                            -- 3 = Sales
)
ORDER BY emp_id;

-- Q20. The NOT IN + NULL trap
-- Concept: why NOT EXISTS is safer than NOT IN

INSERT INTO employee_projects VALUES (NULL, 3);          -- a row with a NULL emp_id

-- (a) NOT IN  -> Expected: (no rows)   <- the bug: NULL in the list kills every row
SELECT emp_name
FROM employees
WHERE emp_id NOT IN (SELECT emp_id FROM employee_projects)
ORDER BY emp_id;

-- (b) NOT EXISTS -> Expected: Meena; Kiran; Sunil; Anita; Rohan; Divya; Suresh; Manoj; Karthik; Sneha; Tara
SELECT e.emp_name
FROM employees e
WHERE NOT EXISTS (
    SELECT 1 FROM employee_projects ep WHERE ep.emp_id = e.emp_id
)
ORDER BY e.emp_id;

DELETE FROM employee_projects WHERE emp_id IS NULL;      -- clean up