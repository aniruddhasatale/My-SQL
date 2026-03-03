# SELECT Basics
USE day4;

# SELECT clause: select the columns to display in the result
SELECT * FROM myemp;
SELECT EMP_ID FROM myemp;
SELECT DEP_ID,EMP_ID,JOB_ID,SALARY,EMAIL FROM myemp;

# Alias : Display name for the column
SELECT DEP_ID, EMP_ID, JOB_ID AS Designation,salary AS monthly_salary FROM myemp;

# DISTINCT Clause : remove duplicate results(rows)

SELECT DEP_ID FROM myemp;
SELECT DISTINCT MGR_ID FROM myemp;
SELECT DISTINCT DEP_ID,MGR_ID FROM myemp;

# LIMIT CLAUSE : First N rows of the table
SELECT * FROM myemp LIMIT 10;
SELECT DISTINCT DEP_ID FROM myemp LIMIT 5;

# Task
# Get dep_id, emp_id,first_name, job_id and email from myemp table
SELECT dep_id,emp_id,first_name,job_id,email from myemp;
# Display the distinct list of job_ids
SELECT job_id FROM myemp;
SELECT DISTINCT job_id FROM myemp;
# display first 5 rows of myemp table
SELECT * FROM myemp LIMIT 5;

# ORDER By clause : sort the result table
-- Ascending order : smallest to largest,Descending order : largest to Smallest
SELECT DISTINCT DEP_ID FROM myemp ORDER BY DEP_ID ASC;
SELECT DISTINCT DEP_ID FROM myemp ORDER BY DEP_ID DESC;

SELECT DEP_ID,EMP_ID,FIRST_NAME,HIRE_DATE,SALARY FROM myemp
ORDER BY DEP_ID ASC;
# sort by date column: ASC : first date to last date, DESC : last date to first date
SELECT DEP_ID,EMP_ID,FIRST_NAME,HIRE_DATE,SALARY FROM myemp
ORDER BY  HIRE_DATE DESC;

# sort by text column : ASC : a to z , DESC : z to a alphabhetically
SELECT DEP_ID,EMP_ID,FIRST_NAME, HIRE_DATE,SALARY FROM myemp
ORDER BY FIRST_NAME DESC;

SELECT DEP_ID,EMP_ID,FIRST_NAME, HIRE_DATE,SALARY FROM myemp
ORDER BY DEP_ID ASC, FIRST_NAME DESC;