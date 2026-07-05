use emp_details;
-- GROUP BY 
-- 1. WAQTD number of employees present in the Employee table.
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;

-- 2. WAQTD number of employees working in each department.
SELECT DEPTNO, COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPTNO;

-- 3. WAQTD number of employees along with the total salary needed to pay each department.
SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPTNO;

-- 4. WAQTD total number of employees working in each department
-- whose names contain the character 'A'.
SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE ENAME LIKE '%A%'
GROUP BY DEPTNO;

-- 5. WAQTD maximum salary along with minimum salary and department number for each department.
SELECT DEPTNO,
       MAX(SAL) AS MAX_SALARY,
       MIN(SAL) AS MIN_SALARY
FROM EMP
GROUP BY DEPTNO;

-- 6. WAQTD total number of employees working in each department
-- hired after 31-Dec-1980, before 01-Jan-1987,
-- and earning a salary between 1000 and 5000.
SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE HIREDATE > TO_DATE('31-DEC-1980','DD-MON-YYYY')
  AND HIREDATE < TO_DATE('01-JAN-1987','DD-MON-YYYY')
  AND SAL BETWEEN 1000 AND 5000
GROUP BY DEPTNO;

-- 7. WAQTD total salary needed to pay employees of each job.
SELECT JOB,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
GROUP BY JOB;

-- 8. WAQTD salaries along with the number of times each salary appears in the Employee table.
SELECT SAL,
       COUNT(*) AS OCCURRENCES
FROM EMP
GROUP BY SAL
ORDER BY SAL;

-- 9. WAQTD number of employees working in each department
-- if at least 4 employees are working in that department.
SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPTNO
HAVING COUNT(*) >= 4;
-- HAVING CLAUSE
-- 1. WAQTD department number and number of employees working in each department
-- if there are at least 2 clerks in each department.

SELECT DEPTNO,
       COUNT(*) AS NO_OF_CLERKS
FROM EMP
WHERE JOB = 'CLERK'
GROUP BY DEPTNO
HAVING COUNT(*) >= 2;


-- 2. WAQTD department number and total salary needed to pay all employees
-- in each department if there are at least 4 employees in that department.

SELECT DEPTNO,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPTNO
HAVING COUNT(*) >= 4;


-- 3. WAQTD number of employees earning more than 1200 in each job
-- and the total salary needed to pay employees of that job,
-- where the total salary exceeds 3800.

SELECT JOB,
       COUNT(*) AS NO_OF_EMPLOYEES,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
WHERE SAL > 1200
GROUP BY JOB
HAVING SUM(SAL) > 3800;


-- 4. WAQTD department number and number of employees working as managers
-- in each department if there are exactly 2 managers.

SELECT DEPTNO,
       COUNT(*) AS NO_OF_MANAGERS
FROM EMP
WHERE JOB = 'MANAGER'
GROUP BY DEPTNO
HAVING COUNT(*) = 2;


-- 5. WAQTD job and maximum salary of employees in each job
-- if the maximum salary exceeds 2600.

SELECT JOB,
       MAX(SAL) AS MAX_SALARY
FROM EMP
GROUP BY JOB
HAVING MAX(SAL) > 2600;


-- 6. WAQTD salaries that are repeated in the Employee table.

SELECT SAL
FROM EMP
GROUP BY SAL
HAVING COUNT(*) > 1;


-- 7. WAQTD hire dates that are duplicated in the Employee table.

SELECT HIREDATE
FROM EMP
GROUP BY HIREDATE
HAVING COUNT(*) > 1;


-- 8. WAQTD average salary of each department
-- if the average salary is less than 3000.

SELECT DEPTNO,
       AVG(SAL) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPTNO
HAVING AVG(SAL) < 3000;


-- 9. WAQTD department numbers having at least 3 employees
-- whose names contain 'A' or 'S'.

SELECT DEPTNO
FROM EMP
WHERE ENAME LIKE '%A%'
   OR ENAME LIKE '%S%'
GROUP BY DEPTNO
HAVING COUNT(*) >= 3;


-- 10. WAQTD minimum and maximum salaries of each job
-- if the minimum salary is greater than 1000
-- and the maximum salary is less than 5000.

SELECT JOB,
       MIN(SAL) AS MIN_SALARY,
       MAX(SAL) AS MAX_SALARY
FROM EMP
GROUP BY JOB
HAVING MIN(SAL) > 1000
   AND MAX(SAL) < 5000;
   -- ORDER BY CLAUSE
   -- 1. WAQTD details of employees based on their salaries in ascending order.
SELECT *
FROM EMP
ORDER BY SAL ASC;

-- 2. WAQTD details of employees based on their salaries in descending order.
SELECT *
FROM EMP
ORDER BY SAL DESC;

-- 3. WAQTD number of employees working in each department
-- if their names contain the character 'A' or 'E',
-- arranged in ascending order of employee count.

SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE ENAME LIKE '%A%'
   OR ENAME LIKE '%E%'
GROUP BY DEPTNO
ORDER BY TOTAL_EMPLOYEES ASC;

-- 4. WAQTD employee details ordered by department number
-- in ascending order and salary in descending order.

SELECT *
FROM EMP
ORDER BY DEPTNO ASC, SAL DESC;
--  GROUP BY AND 
-- 1. WAQTD number of employees working in each department except President.

SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE JOB <> 'PRESIDENT'
GROUP BY DEPTNO;


-- 2. WAQTD total salary needed to pay all employees in each job.

SELECT JOB,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
GROUP BY JOB;


-- 3. WAQTD number of employees working as Manager in each department.

SELECT DEPTNO,
       COUNT(*) AS NO_OF_MANAGERS
FROM EMP
WHERE JOB = 'MANAGER'
GROUP BY DEPTNO;


-- 4. WAQTD average salary of each department excluding department 20.

SELECT DEPTNO,
       AVG(SAL) AS AVERAGE_SALARY
FROM EMP
WHERE DEPTNO <> 20
GROUP BY DEPTNO;


-- 5. WAQTD number of employees having the character 'A' in their names in each job.

SELECT JOB,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE ENAME LIKE '%A%'
GROUP BY JOB;


-- 6. WAQTD number of employees and average salary of employees
-- whose salary is greater than 2000 in each department.

SELECT DEPTNO,
       COUNT(*) AS TOTAL_EMPLOYEES,
       AVG(SAL) AS AVERAGE_SALARY
FROM EMP
WHERE SAL > 2000
GROUP BY DEPTNO;


-- 7. WAQTD total salary needed to pay Salesmen
-- and number of Salesmen in each department.

SELECT DEPTNO,
       COUNT(*) AS NO_OF_SALESMEN,
       SUM(SAL) AS TOTAL_SALARY
FROM EMP
WHERE JOB = 'SALESMAN'
GROUP BY DEPTNO;


-- 8. WAQTD number of employees and maximum salary in each job.

SELECT JOB,
       COUNT(*) AS TOTAL_EMPLOYEES,
       MAX(SAL) AS MAX_SALARY
FROM EMP
GROUP BY JOB;


-- 9. WAQTD maximum salary given to an employee in each department.

SELECT DEPTNO,
       MAX(SAL) AS MAX_SALARY
FROM EMP
GROUP BY DEPTNO;


-- 10. WAQTD number of times salaries are present in the Employee table.

SELECT SAL,
       COUNT(*) AS OCCURRENCES
FROM EMP
GROUP BY SAL
ORDER BY SAL;