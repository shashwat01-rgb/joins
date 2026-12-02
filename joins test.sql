CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (dept_id, dept_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (emp_id, emp_name, dept_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);


SELECT * FROM departments;

SELECT * FROM employees;


-- ==========================================
-- QUESTION 01
-- Employees who belong to a department
-- INNER JOIN
-- ==========================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;


-- ==========================================
-- QUESTION 02
-- Every employee including those without department
-- LEFT JOIN
-- ==========================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id;


-- ==========================================
-- QUESTION 03
-- Every department including empty departments
-- LEFT JOIN
-- ==========================================

SELECT
    d.department_name,
    e.employee_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id;


-- ==========================================
-- QUESTION 04
-- Employees without assigned department
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;


-- ==========================================
-- QUESTION 05
-- Departments having no employees
-- ==========================================

SELECT
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;


-- ==========================================
-- QUESTION 06
-- Employees working in Noida departments
-- ==========================================

SELECT
    e.employee_name,
    d.department_name,
    d.location
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE d.location = 'Noida';


-- ==========================================
-- QUESTION 07
-- IT employees earning more than 55000
-- ==========================================

SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT'
AND e.salary > 55000;


-- ==========================================
-- QUESTION 08
-- Employee names, department names and salaries
-- Highest salary first
-- ==========================================

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY e.salary DESC;


-- ==========================================
-- QUESTION 09
-- Every possible employee-department pairing
-- CROSS JOIN
-- ==========================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
CROSS JOIN departments d;


-- ==========================================
-- QUESTION 10
-- All employees and departments
-- FULL OUTER JOIN simulation in MySQL
-- ==========================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id

UNION

SELECT
    e.employee_name,
    d.department_name
FROM employees e
RIGHT JOIN departments d
    ON e.department_id = d.department_id;


-- ==========================================
-- QUESTION 11
-- Count employees in each department
-- Including empty departments
-- ==========================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- ==========================================
-- QUESTION 12
-- Total salary expense of each department
-- Show zero for empty departments
-- ==========================================

SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- ==========================================
-- QUESTION 13
-- Departments having at least two employees
-- GROUP BY and HAVING
-- ==========================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name
HAVING COUNT(e.employee_id) >= 2;


-- ==========================================
-- QUESTION 14
-- Average salary of each department
-- ==========================================

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- ==========================================
-- QUESTION 15
-- Highest-paid employee in each department
-- Including ties
-- ==========================================

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- ==========================================
-- QUESTION 16
-- Employees earning more than department average
-- ==========================================

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- ==========================================
-- QUESTION 17
-- Every employee with manager name
-- SELF JOIN
-- ==========================================

SELECT
    e.employee_name AS employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;


-- ==========================================
-- QUESTION 18
-- Employee pairs working in same department
-- No duplicate or reversed pairs
-- ==========================================

SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
    ON e1.department_id = e2.department_id
    AND e1.employee_id < e2.employee_id;


-- ==========================================
-- QUESTION 19
-- All departments and employees earning above 50000
-- Retain departments without qualifying employees
-- ==========================================

SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
    AND e.salary > 50000;


-- ==========================================
-- QUESTION 20
-- Managers with at least two direct reports
-- SELF JOIN, GROUP BY and HAVING
-- ==========================================

SELECT
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS direct_reports
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.employee_id
GROUP BY
    m.employee_id,
    m.employee_name
HAVING COUNT(e.employee_id) >= 2;


