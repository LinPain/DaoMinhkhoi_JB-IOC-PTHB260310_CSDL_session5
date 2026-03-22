CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(10,2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id)
);

--Data
INSERT INTO departments (dept_name) VALUES ('IT'), ('HR'), ('Finance');
INSERT INTO employees (emp_name, dept_id, salary, hire_date) VALUES 
('Huy', 1, 18000000, '2021-01-01'), 
('Mai', 2, 12000000, '2020-05-10'),
('Trung', 1, 20000000, '2022-03-15');
INSERT INTO projects (project_name, dept_id) VALUES ('AI Mentor', 1), ('Payroll System', 3);
--1
SELECT 
    e.emp_name AS "Tên nhân viên", 
    d.dept_name AS "Phòng ban", 
    e.salary AS "Lương"
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;
--2
SELECT 
    SUM(salary) AS "Tổng quỹ lương",
    AVG(salary) AS "Lương trung bình",
    MAX(salary) AS "Lương cao nhất",
    MIN(salary) AS "Lương thấp nhất",
    COUNT(emp_id) AS "Số nhân viên"
FROM employees;
--3
SELECT 
    d.dept_name, 
    AVG(e.salary) AS avg_salary
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING AVG(e.salary) > 15000000;
--4
SELECT 
    p.project_name, 
    d.dept_name, 
    e.emp_name
FROM projects p
JOIN departments d ON p.dept_id = d.dept_id
JOIN employees e ON d.dept_id = e.dept_id;
--5
SELECT emp_name, dept_id, salary
FROM employees e1
WHERE salary = (
    SELECT MAX(salary) 
    FROM employees e2 
    WHERE e1.dept_id = e2.dept_id
);
--6
SELECT dept_id FROM employees
UNION
SELECT dept_id FROM projects;

SELECT dept_id FROM employees
INTERSECT
SELECT dept_id FROM projects;