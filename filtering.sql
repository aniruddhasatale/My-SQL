# Filtering : WHERE Clause
USE day4;
# comparision  operators
SELECT DEP_ID, EMP_ID,HIRE_DATE, JOB_ID, SALARY FROM myemp
WHERE DEP_ID = 60;

SELECT DEP_ID, EMP_ID,HIRE_DATE, JOB_ID, SALARY FROM myemp
WHERE DEP_ID <> 60;

SELECT DEP_ID, EMP_ID,HIRE_DATE, JOB_ID, SALARY FROM myemp
WHERE DEP_ID !=60;

SELECT DEP_ID, EMP_ID,HIRE_DATE, JOB_ID, SALARY FROM myemp
WHERE DEP_ID IN  (60,30);

SELECT DEP_ID, EMP_ID,HIRE_DATE, JOB_ID, SALARY FROM myemp
WHERE DEP_ID NOT IN  (60,30);

#employees with salary > 10k
SELECT * FROM myemp WHERE SALARY > 10000;

#employees with salary < 4k
SELECT * FROM myemp WHERE SALARY < 4000;

#employees with minimum salary 13kk
SELECT * FROM myemp WHERE SALARY >=13000;

#employees with max salary  3k
SELECT * FROM myemp WHERE SALARY <= 3000;

#employees with salary from 10k to 15k
SELECT * FROM myemp WHERE SALARY BETWEEN 10000 AND 15000;

#employee hired between 1995 to 2000
SELECT * FROM myemp WHERE HIRE_DATE BETWEEN "1995-01-01" AND "2000-12-31";

# Wildcard Filtering --> LIKE operator
#uses wildcard match also called as pattern matching
#matches a part of a text or pattern
#wildcard characters 1) % : zero or characters 2) :single character

SELECT EMP_ID,FIRST_NAME,JOB_ID FROM myemp
WHERE FIRST_NAME LIKE 'a%';

SELECT EMP_ID,FIRST_NAME,JOB_ID FROM myemp
WHERE FIRST_NAME LIKE '%a';

SELECT EMP_ID,FIRST_NAME,JOB_ID FROM myemp
WHERE FIRST_NAME LIKE '%CLERK';

SELECT EMP_ID,FIRST_NAME,JOB_ID FROM myemp
WHERE FIRST_NAME LIKE 'SA%';









#employee with second character 'a'
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE '_a%';

#employee with 2nd last character 'a'
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE '%a_';

#employee with 3rd character 'a'   
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE '_a%';

#employee with 3rd last character 'a'
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE '%a_';

#employee with first names of length 5
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE '_____';

#employee with first names starting with 'j' and length 5
SELECT FIRST_NAME FROM myemp WHERE FIRST_NAME LIKE 'j_____';



#combine conditions : Logical operators
#AND : conditions are compulsory
#OR :conditions are optional

#employee hired after 2000 and earing more than 10k
SELECT EMP_ID,HIRE_DATE,SALARY FROM myemp WHERE HIRE_DATE > "2000-12-31" AND SALARY > 10000;

#employee working as clerk and earning less than 3k
SELECT EMP_ID,JOB_ID,SALARY FROM myemp WHERE JOB_ID LIKE '%CLERK' AND SALARY < 3000; 

#employee working as 'AD_VP' or earning more than 10k
SELECT EMP_ID,JOB_ID,SALARY FROM myemp WHERE JOB_ID ="AD_VP" OR SALARY > 10000;














