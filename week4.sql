-- TASK1:
SELECT COUNT(employee_id), department_id
FROM employees
GROUP BY department_id;

-- TASK2:
SELECT AVG(salary) AS avg_sal, job_id
FROM employees
GROUP BY job_id
HAVING avg_sal>8000;

-- TASK3:
SELECT SUM(salary)
FROM employees
WHERE job_id LIKE '%MGR';
SELECT SUM(
  CASE
    WHEN job_id LIKE '%MGR' THEN salary
    ELSE 0
  END)
FROM employees;

-- TASK4:
SELECT SUM(salary), location_id
FROM employees
JOIN departments
ON employees.department_id = departments.department_id
GROUP BY location_id;

-- TASK5:
/*
(INCORRECT:)
SELECT MAX(salary), job_id
FROM employees
GROUP BY department_id, job_id;
*/
-- (HAS A LOOPHOLE)
SELECT job_id, salary
FROM employees
WHERE salary IN (
  SELECT MAX(salary)
  FROM employees
  GROUP BY department_id
);

-- TASK6:
SELECT COUNT(department_id), location_id
FROM departments
GROUP BY location_id;

-- TASK7:
SELECT MAX(hire_date), MIN(hire_date), department_id
FROM employees
GROUP BY department_id;

-- TASK8:
SELECT COUNT(DISTINCT job_id) AS jobs, department_id
FROM employees
GROUP BY department_id
HAVING COUNT(jobs) > 5;

-- TASK9:
SELECT
  CASE
    WHEN salary>10000 THEN 'HIGH'
    WHEN salary BETWEEN 5000 AND 10000 THEN 'Medium'
    WHEN salary>10000 THEN 'LOW'
  END AS sal_level,
COUNT(employee_id)
FROM employees
GROUP BY sal_level;

-- TASK10:
