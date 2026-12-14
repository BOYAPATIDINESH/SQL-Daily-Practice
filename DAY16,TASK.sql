-- SUBQUERIES PRACTICE

USE EMP;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept     VARCHAR(30) PRIMARY KEY,
    location VARCHAR(30)
);

INSERT INTO departments VALUES
('IT',        'Hyderabad'),
('HR',        'Mumbai'),
('Sales',     'Delhi'),
('Finance',   'Pune'),
('Marketing', 'Chennai');   -- no employees here

CREATE TABLE employees (
    id     INT PRIMARY KEY,
    name   VARCHAR(50),
    dept   VARCHAR(30),
    salary INT
);

INSERT INTO employees VALUES
(1,  'Asha',    'IT',      90000),
(2,  'Ravi',    'IT',      75000),
(3,  'Meena',   'HR',      75000),
(4,  'Kiran',   'HR',      60000),
(5,  'Sana',    'Sales',   50000),
(6,  'Arjun',   'IT',      85000),
(7,  'Priya',   'IT',      65000),
(8,  'Vikram',  'Sales',   70000),
(9,  'Neha',    'Sales',   55000),
(10, 'Rohit',   'Finance', 95000),
(11, 'Divya',   'Finance', 80000),
(12, 'Suresh',  'Finance', 80000),
(13, 'Lakshmi', 'HR',      52000),
(14, 'Manoj',   'IT',      75000),
(15, 'Anita',   'Sales',   70000),
(16, 'Karthik', 'Finance', 62000),
(17, 'Pooja',   'HR',      68000),
(18, 'Sandeep', 'IT',      58000),
(19, 'Tara',    'Sales',   48000),
(20, 'Nikhil',  'Finance', 72000);

-- Reference numbers:
-- Company average = 69250
-- IT avg 74666.67 | HR avg 63750 | Sales avg 58600 | Finance avg 77800

-- SECTION A: Nth highest / lowest salary

-- Q1. 2nd highest salary                      -> 90000
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Q2. 3rd highest salary (nested twice)       -> 85000
SELECT MAX(salary) AS third_highest
FROM employees
WHERE salary < (SELECT MAX(salary)
                FROM employees
                WHERE salary < (SELECT MAX(salary) FROM employees));

-- Q3. 5th highest salary (correlated)         -> 75000
SELECT DISTINCT salary
FROM employees e1
WHERE 4 = (SELECT COUNT(DISTINCT salary)
           FROM employees e2
           WHERE e2.salary > e1.salary);

-- Q4. 2nd lowest salary                       -> 50000
SELECT MIN(salary) AS second_lowest
FROM employees
WHERE salary > (SELECT MIN(salary) FROM employees);

-- SECTION B: Comparing with an aggregate

-- Q5. Earning above company average           -> 11 rows
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Q6. Earning below company average           -> 9 rows
SELECT name, salary
FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees);

-- Q7. Lowest paid employee                    -> Tara, 48000
SELECT name, salary
FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

-- Q8. Earning more than Ravi                  -> Rohit, Asha, Arjun, Divya, Suresh
SELECT name, salary
FROM employees
WHERE salary > (SELECT salary FROM employees WHERE name = 'Ravi');

-- SECTION C: IN / NOT IN

-- Q9. Same department as Kiran (excluding him) -> Meena, Lakshmi, Pooja
SELECT name, dept
FROM employees
WHERE dept = (SELECT dept FROM employees WHERE name = 'Kiran')
  AND name <> 'Kiran';

-- Q10. Employees in the Hyderabad office       -> 6 IT employees
SELECT name, dept
FROM employees
WHERE dept IN (SELECT dept FROM departments WHERE location = 'Hyderabad');

-- Q11. Salaries shared by more than one person -> 7 rows
SELECT name, salary
FROM employees
WHERE salary IN (SELECT salary
                 FROM employees
                 GROUP BY salary
                 HAVING COUNT(*) > 1)
ORDER BY salary DESC;

-- Q12. Departments with someone earning >= 90000 -> IT, Finance
SELECT dept, location
FROM departments
WHERE dept IN (SELECT dept FROM employees WHERE salary >= 90000);

-- SECTION D: ANY / ALL

-- Q13. Earning more than at least one Finance employee -> 13 rows
SELECT name, salary
FROM employees
WHERE salary > ANY (SELECT salary FROM employees WHERE dept = 'Finance');

-- Q14. Earning more than every HR employee     -> Rohit, Asha, Arjun, Divya, Suresh
SELECT name, salary
FROM employees
WHERE salary > ALL (SELECT salary FROM employees WHERE dept = 'HR');

-- SECTION E: EXISTS

-- Q15. Departments with no employees           -> Marketing
SELECT d.dept, d.location
FROM departments d
WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.dept = d.dept);

-- SECTION F: Correlated subqueries

-- Q16. Above their own department's average    -> 11 rows
SELECT name, dept, salary
FROM employees e1
WHERE salary > (SELECT AVG(salary)
                FROM employees e2
                WHERE e2.dept = e1.dept);

-- Q17. Highest paid in each department         -> 5 rows (Sales has a tie)
SELECT name, dept, salary
FROM employees e1
WHERE salary = (SELECT MAX(salary)
                FROM employees e2
                WHERE e2.dept = e1.dept)
ORDER BY dept;

-- Q18. Not the top earner in their department  -> 15 rows
SELECT name, dept, salary
FROM employees e1
WHERE salary < (SELECT MAX(salary)
                FROM employees e2
                WHERE e2.dept = e1.dept);

-- SECTION G: Subquery in SELECT and FROM

-- Q19. Each employee with their department's average -> 20 rows
SELECT name, dept, salary,
       (SELECT ROUND(AVG(salary), 0)
        FROM employees e2
        WHERE e2.dept = e1.dept) AS dept_avg
FROM employees e1;

-- Q20. Departments whose average is above company average -> IT, Finance
SELECT dept, avg_sal
FROM (SELECT dept, AVG(salary) AS avg_sal
      FROM employees
      GROUP BY dept) AS d
WHERE avg_sal > (SELECT AVG(salary) FROM employees);