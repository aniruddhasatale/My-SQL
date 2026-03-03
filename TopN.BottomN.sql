USE day4;

# TopN/BottomN Results
SELECT EMP_ID, SALARY FROM myemp
ORDER BY SALARY DESC
LIMIT 5;

#Top 5 recently hired employees
SELECT EMP_ID,HIRE_DATE FROM myemp
ORDER BY HIRE_DATE DESC
LIMIT 5;


# Bottom 5 employee by salary
SELECT EMP_ID, SALARY FROM myemp
ORDER BY SALARY ASC
LIMIT 5;

#Employee with the 4th highest salary
SELECT EMP_ID,SALARY FROM myemp
ORDER BY SALARY DESC
LIMIT 6,1;