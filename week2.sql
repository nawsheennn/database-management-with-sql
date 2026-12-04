-- Q1:
SELECT EMPLOYEE_ID, Hire_Date
FROM employee
WHERE Hire_Date > '2021-01-01'

-- Q2:
SELECT First_Name, Last_Name, Salary AS "Annual Salary"
FROM employee
WHERE Salary>8000;

-- Q3:
SELECT Employee_ID, CONCAT (First_Name, ' ', Last_Name) AS 'Name'
FROM employee;

-- Q4:
SELECT * FROM employee
WHERE Job_ID IN (SELECT Job_Id FROM job WHERE INSTR(Job_Title, 'Manager'));

-- Q5:
SELECT * FROM employee 
WHERE Department_Id = 10 OR Department_Id = 20
ORDER BY Hire_Date;

-- Q6:
SELECT * FROM department 
WHERE Department_Id NOT IN (SELECT DISTINCT Department_Id FROM employee);

-- Q7:
SELECT * FROM employee 
WHERE Manager_Id IS NULL;

-- Q8:
SELECT * 
FROM employee
WHERE Hire_Date IN
(SELECT Hire_Date FROM employee
 GROUP BY Hire_Date
 HAVING COUNT(*) > 1);

-- Q9:
SELECT * 
FROM employee
WHERE Salary > (SELECT AVG(Salary) FROM employee);

-- Q10:
SELECT * FROM employee 
WHERE Commission_pct IS NULL AND Manager_Id IS NOT NULL;

-- Q11:
SELECT Employee_Id, First_Name, Salary FROM employee 
WHERE Salary BETWEEN 7000 and 10000
ORDER BY Salary DESC, First_Name ASC;

-- Q12:
SELECT * FROM employee
ORDER BY Hire_Date DESC
LIMIT 3;

