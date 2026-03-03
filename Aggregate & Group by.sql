# Column Functions: 
-- Aggregate Functions: Creates Summary of column data
-- SUM() : add all numbers from the column
-- AVG() : average of all numbers in the column
-- MIN() : smallest number
-- MAX() : largest number
-- COUNT() : count non-null values in the column

-- Note: all aggreagte functions igonore NULL values
   
# Examples:

SELECT SUM(SALARY),AVG(SALARY),MIN(SALARY),MAX(SALARY),COUNT(SALARY)
FROM MYEMP;

SELECT COUNT(*) AS ROWS_COUNT,
COUNT(DEP_ID) AS VALUE_COUNT,
COUNT(DISTINCT DEP_ID) AS DISTINCT_VALUE_COUNT
FROM MYEMP;

SELECT 
COUNT(*) AS ROWS_COUNT,
COUNT(EMAIL) AS EMAIL_COUNT,
COUNT(*)-COUNT(EMAIL) AS NULL_COUNTS,
SUM(ISNULL(EMAIL)) AS NULL_COUNT2
FROM MYEMP;

# Aggregations:
use day4;
select * from myemp;

-- 1.(a) total employees
select count (EMP_ID) from myemp;

-- 1.(b) count of job ids
SELECT COUNT(DISTINCT JOB_ID) FROM MYEMP;

-- 1.(c) difference between min and max salary
select Max(Salary)-Min(Salary) from myemp;

-- 2. total employees working in dept 50
select count(emp_id) from myemp
where (dep_id) = 50;

-- 3. total salary distributed to job_id IT_PROG
select sum(salary) from myemp
where job_id="it_prog";

-- 4. min and max salary of a clerk
 select min(salary),max(salary) from myemp
 where job_id like '%clerk';
 
-- 5. employeees hired after year 2000
select count(emp_id) from myemp where year(hire_date)>2000; 

select count(emp_id) from myemp where hire_date > "2000-12-31";

# GROUP BY Clause: Summary Tables

-- 1. total employees per department
SELECT DEP_ID,COUNT(EMP_ID) AS EMP_COUNT FROM MYEMP
GROUP BY DEP_ID;

-- 2. total employees working under each manager
SELECT MGR_ID,COUNT(EMP_ID) AS EMP_COUNT FROM MYEMP
GROUP BY MGR_ID;

-- 3. total employees hired by month
select monthname(hire_date) as HIRE_MONTH ,COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
group by HIRE_MONTH;

select monthname(hire-date) as HIRE_MONTH ,COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
group by MONTHNAME(HIRE_MONTH);

-- 4. total employees and average salary for each job_id
SELECT JOB_ID, COUNT(EMP_ID),AVG(SALARY)
FROM myemp
GROUP BY JOB_ID;

-- 5. employees and manager count for each dept (task)
SELECT DEP_ID ,COUNT(EMP_ID) AS EMPCOUNT,COUNT(distinct MGR_ID) AS MGRCOUNT
FROM myemp
GROUP BY DEP_ID;

-- EMP TO MGR RATIO FOR EACH DEPT
SELECT DEP_ID ,
COUNT(EMP_ID) AS EMPCOUNT,
COUNT(distinct MGR_ID) AS MGRCOUNT,
ROUND(COUNT(EMP_ID)/COUNT(distinct MGR_ID),0) AS EMP_TO_MGR_RATIO 
FROM myemp
GROUP BY DEP_ID;

-- 6. total salary distributed by dep and manager
SELECT DEP_ID, MGR_ID, SUM(SALARY) AS TOTALSALARY
FROM myemp
group by DEP_ID,MGR_ID;

-- 7. total employees hired by year and month
SELECT
YEAR(HIRE_DATE) AS HIRE_YEAR,
monthname(HIRE_DATE) AS HIRE_MONTH,
COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
GROUP BY HIRE_YEAR,HIRE_MONTH;


# HAVING Clause: Filter on Aggregated Columns
-- 1. department wise total employees, with emp count more than 10
SELECT DEP_ID,COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
GROUP BY DEP_ID
HAVING COUNT(EMP_ID) > 10;

SELECT DEP_ID,COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
GROUP BY DEP_ID
HAVING EMP_COUNT;

-- 2. get departments with total salary greater than 1L
   SELECT DEP_ID, SUM(SALARY) AS TOTAL_SALARY
   FROM myemp
   group by DEP_ID 
   having SUM(SALARY) >100000;
   
-- 3. job_ids with avg salary > 5k and emp_count > 5
SELECT JOB_ID,AVG(SALARY) AS AVG_SALARY, COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
group by JOB_ID
HAVING AVG_SALARY >5000 AND EMP_COUNT>5;

-- 4. find job_ids with employee count equals one.
SELECT JOB_ID ,COUNT(EMP_ID)
FROM myemp
GROUP BY JOB_ID
HAVING COUNT(EMP_ID)=1;

-- 5. get employees hired by department after 2000
SELECT DEP_ID, COUNT(EMP_ID) AS EMP_COUNT
FROM myemp
WHERE YEAR (HIRE_DATE)>2000
GROUP BY DEP_ID,HIRE_YEAR;

-- 6. get avg salary and avg commission_pct of employees per job_id receiving commission
SELECT JOB_ID ,AVG(SALARY),AVG(COMMISSION_PCT) AS AVG_CP
FROM myemp
WHERE COMMISSION_PCT > 0
GROUP BY JOB_ID;

-- 7. find job_ids with max salary > 5k, for employees hired after 2000
SELECT JOB_ID , MAX(SALARY) AS MAXSAL
FROM myemp
WHERE YEAR(HIRE_DATE)>2000
GROUP BY JOB_ID
HAVING MAX(SALARY) > 5000;

-- 8. get departments with total salary greater than 5k, excluding dep 50
SELECT DEP_ID , SUM(SALARY) AS TOTSAL
FROM myemp
WHERE DEP_ID <> 50
GROUP BY DEP_ID
HAVING TOTSAL > 5000;
















































































