USE day4;
# Derived Columns : 
-- new columns generated in result table
-- by - Formulas & functions in SELECT Clause

select emp_id,first_name,last_name,email,salary,
concat(first_name," ",last_name) as emp_name, ifnull(email,"---") as email2,truncate(salary,2)
from myemp;

# CASE statement
-- Used to execute conditional logic in SQL
-- Can be written in two ways -> 1. applied to one column  2. applied to more than one column
-- Use : with    			  -> 1. SELECT query		2. ORDER BY clause		3. Aggregate Functions

# Syntax:
/*
	CASE 
		WHEN condition1 THEN expression/category
        WHEN condition2 THEN expression/category
        ...
        ELSE expression/category
	END AS alias
*/		

/*
	CASE column_name 
		WHEN value1 THEN expression/category
        WHEN value2 THEN expression/category
        ...
        ELSE expression/category
	END AS alias
*/

# Derived Columns Examples:

/* 
- write a query to display EMP_ID, JOB_ID, DEP_ID, SALARY AND 
- 10% INCREASE IN SALARY FOR EVERY EMPLOYEE.
- REVISED_SALARY = SALARY * 1.1
*/
select emp_id,job_id,dep_id,salary, salary *1.1 as revised_salary
from myemp;

/*
- write a query to display EMP_ID, DEP_ID, JOB_ID and
- ANNUAL SALARY for every employee
- ANNUAL SALARY = SALARY * 12
*/
select emp_id,dep_id,job_id , salary *12 as annual_salary
from myemp;

# Derived: Conditional Columns Examples:
/*
- increase salary by 10% for JOB_ID = 'AD_PRES'
- increase salary by 20% for JOB_ID = 'IT_PROG'
- keep salary for other JOB_IDs as it is.
*/
select emp_id,job_id,salary,
case
when job_id = "ad_pres" then salary*1.1
when job_id = "it_prog" then salary*1.2
else salary
end as revised_salary
from myemp;
/*
- increase salary by 10% for JOB_ID = 'AD_PRES'
- increase salary by 20% for EMP_ID = 104
- keep other salaries as it is.
*/
SELECT EMP_ID,JOB_ID,SALARY,
CASE
WHEN JOB_ID = "AD_PRES" THEN SALARY*1.1
WHEN EMP_ID = 104 THEN SALARY *1.2
ELSE SALARY
END AS REVISED_SALARY
FROM MYEMP;
/*
- display PAY_LEVEL for every employee as
- 'LOW'		: when SALARY is less than 10000
- 'MEDIUM'	: when SALARY is less than 20000
- 'HIGH'	: when SALARY is greater than or equals to 20000
*/
select emp_id ,salary,
case
when salary < 10000 then "LOW"
when salary < 20000 then "Medium"
else "HIGH"
END AS PAY_LEVEL
FROM MYEMP;


/*
Salary Category:
"High salary"	: SALARY is greater than 10k
"Low Salary:	: Otherwise
*/
SELECT EMP_ID,SALARY,IF(SALARY > 10000,"HIGH SALARY","LOW SALARY") AS SALARY_CATEGORY
FROM MYEMP;

/*
Earnings Status:
"High Earner"		: SALARY greater than 10k AND COMMISSION_PCT is greater than 0.1
"Regular Earner"	: Otherwise
*/
SELECT EMP_ID,SALARY,COMMISSION_PCT,IF( SALARY >10000 AND COMMISSION_PCT >0.1,"HIGH EARNER",'REGULAR EARNER') AS EARNINGS_STATUS
FROM MYEMP; 

/*
Commission Category:
"Above 10%"		: COMMISSION_PCT is greater than 0.1
"Below 10%"		: Otherwise
*/

SELECT EMP_ID,COMMISSION_PCT,IF(COMMISSION_PCT >0.1,"ABOVE 10%","BELOW 10%") AS COMMISSION_CATEGORY
FROM MYEMP;
-- -----------------------------------------------------------------------------
-- H/W:
-- DATE COLUMN
-- NEW COLUMN : FINANCIAL QUARTER
-- 'FQ1': APRIL - JUNE
-- 'FQ2': JULY - SEP
-- 'FQ3': OCT - DEC
-- 'FQ4': JAN - MAR

SELECT  EMP_ID,HIRE_DATE,
CASE
WHEN MONTHNAME(HIRE_DATE) = "APRIL" OR "MAY "OR "JUNE" THEN "FQ1"
WHEN MONTHNAME(HIRE_DATE) = "JULY"OR"AUGUST"OR"SEPTEMBER" THEN "FQ2"
WHEN MONTHNAME(HIRE_DATE) = "OCT0BER "OR"NOVEMBER"OR" DECEMBER "THEN "FQ3"
ELSE "FQ4"
END AS FINANCIAL_QUARTER
FROM MYEMP;

-- NEW COLUMN : FINANCIAL MONTH
-- 'FM1': April, 'FM2': May, 'FM3': June, .... , 'FM12': March
SELECT EMP_ID,HIRE_DATE,
CASE
WHEN MONTHNAME(HIRE_DATE)= "APRIL"THEN "FM1"
WHEN MONTHNAME(HIRE_DATE)='MAY'THEN"FM2"
WHEN MONTHNAME(HIRE_DATE)= "JUNE"THEN "FM3"
WHEN MONTHNAME(HIRE_DATE)= "JULY"THEN "FM4"
WHEN MONTHNAME(HIRE_DATE)= "AUGUST"THEN "FM5"
WHEN MONTHNAME(HIRE_DATE)= "SEPTEMBER"THEN "FM6"
WHEN MONTHNAME(HIRE_DATE)= "OCTOBER"THEN "FM7"
WHEN MONTHNAME(HIRE_DATE)= "NOVEMBER"THEN "FM8"
WHEN MONTHNAME(HIRE_DATE)= "DECEMBER"THEN "FM9"
WHEN MONTHNAME(HIRE_DATE)= "JANUARY"THEN "FM10"
WHEN MONTHNAME(HIRE_DATE)= "FEBRUARY"THEN "FM11"
WHEN MONTHNAME(HIRE_DATE)= "MARCH"THEN "FM12"
END AS FINANCIAL_MONTH
FROM MYEMP;


-- sorting on derived columns (alias can be used in ORDER BY)
SELECT EMP_ID, YEAR(HIRE_DATE) AS HIRE_YEAR FROM myemp
ORDER BY HIRE_YEAR DESC;

-- filtering on derived columns (alias cannot be used in WHERE)
SELECT EMP_ID, YEAR(HIRE_DATE) AS HIRE_YEAR FROM myemp
WHERE YEAR(HIRE_DATE) > 2000;


	















