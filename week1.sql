-- Database creation (departments and employees)

CREATE DATABASE company;

CREATE TABLE employees (
    employee_id int,
    first_name varchar(20),
    last_name varchar(20),
    salary int,
    date_of_hire date,
    department_id int,
    manager_id int
);

ALTER TABLE employees
ADD PRIMARY KEY (employee_id);

ALTER TABLE employees
ADD FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE departments (
    department_id int,
    department_name varchar(50),
    manager_id int,
    manager_name varchar(20)
);

ALTER TABLE departments
ADD PRIMARY KEY (department_id);

ALTER TABLE employees
ADD FOREIGN KEY (department_id) REFERENCES departments(department_id);


-- TASK1:
SELECT * FROM departments;

-- TASK2:
SELECT first_name, last_name FROM employees;

-- TASK3:
SELECT last_name, salary/12 
FROM employees;

-- TASK4:
SELECT * FROM `employees`
WHERE salary>=5000;

-- TASK5:
SELECT * FROM employees
WHERE date_of_hire>'2021-01-01';

-- TASK7:
SELECT first_name, last_name, salary AS "ANNUAL_SAL"
FROM employees
WHERE salary > 6000;

-- TASK8:
SELECT * FROM employees 
WHERE department_id = 10 OR department_id = 20
ORDER BY date_of_hire;

-- TASK9:
SELECT * FROM `employees` 
WHERE date_of_hire < '2019-01-01' AND salary < 5000;

-- TASK10:
SELECT * FROM employees
WHERE salary > (SELECT AVG (salary) FROM employees);

-- TASK12:
SELECT * FROM employees
WHERE manager_id IS NULL;
