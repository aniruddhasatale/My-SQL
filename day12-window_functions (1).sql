
-- Windows : PARTITIONS CREATED BY PARTITION BY CLAUSE

# Window Functions : functions applied to the windows
/*
1. divide the result set into subsets/partitions and 
2. apply window functions to each partition 
3. written in select clause and derive new columns
*/

# Syntax
/*
	SELECT 
		column1, column2,
		function(aggregation) OVER (PARTITION BY ... ORDER BY...)
	FROM table1
    	WHERE condition;
*/

# Window Functions:
# Aggregate Functions:
USE day4;
SELECT SUM(SALARY) FROM myemp;

SELECT 
	DEP_ID, EMP_ID, SALARY, 
	SUM(SALARY) OVER (),
    SUM(SALARY) OVER (PARTITION BY DEP_ID)
FROM myemp;

SELECT 
	DEP_ID, EMP_ID, SALARY,
    AVG(SALARY) OVER (PARTITION BY DEP_ID) AS DEP_AVG,
    MIN(SALARY) OVER (PARTITION BY DEP_ID) AS DEP_MIN,
    MAX(SALARY) OVER (PARTITION BY DEP_ID) AS DEP_MAX
FROM myemp;

-- ----------------------------------------------------------------------------------------------
-- Rank functions
USE day4;

-- 1. ROW_NUMBER() 
-- :Assigns a sequential integer to every row within its partition
SELECT 
	ROW_NUMBER() OVER () AS table_index,
	DEP_ID,
    EMP_ID, JOB_ID
FROM myemp;

SELECT 
	DEP_ID, 
    ROW_NUMBER() OVER (PARTITION BY DEP_ID) AS emp_index,
    EMP_ID, JOB_ID
FROM myemp;

-- 2. RANK()
-- :Assigns a rank to every row within its partition
-- :Assigns the same rank to the rows with equal values
-- :There is a gap in the sequence of ranked values for every repeated value in the ordered sequence

-- 3. DENSE_RANK()
-- :Assigns a rank to every row within its partition
-- :Assigns the same rank to the rows with equal values
-- :There is no gap in the sequence of ranked values 

SELECT 
	DEP_ID, EMP_ID, SALARY,
    RANK() OVER (ORDER BY SALARY DESC)
FROM myemp;

SELECT 
	DEP_ID, EMP_ID, SALARY,
    RANK() OVER (PARTITION BY DEP_ID ORDER BY SALARY DESC) AS _RANK,
    DENSE_RANK() OVER (PARTITION BY DEP_ID ORDER BY SALARY DESC) AS DRANK
FROM myemp;

-- ----------------------------------------------------------------------------------------------
-- Value Functions/ Analytical Functions
USE retail;
-- 4. LEAD()
-- :Returns the value of the Nth row after the current row in a partition. 
-- :It returns NULL if no subsequent row exists.

-- 5. LAG()
-- :Returns the value of the Nth row before the current row in a partition. 
-- :It returns NULL if no preceding row exists.

SELECT *, 
	LAG(sales,1) OVER () AS PY_Sales,
    LAG(sales,2) OVER () AS Sales_2yrs_before,
    sales - LAG(sales,1) OVER () AS YoY_Sales,
    (sales - LAG(sales,1) OVER ())/LAG(sales,1) OVER () * 100 AS Growth,
	LEAD(sales,1) OVER () AS NY_Sales
FROM revenue;

USE classicmodels;

SELECT * FROM payments;

SELECT *, 
	FIRST_VALUE(paymentdate) OVER (PARTITION BY customerNumber ORDER BY paymentDate) AS first_pd,
    LAST_VALUE(paymentdate) OVER (PARTITION BY customerNumber) AS last_pd
FROM payments;

-- 6. FIRST_VALUE()
-- :Returns the value of the specified expression with respect to the first row in the window frame.

-- 7. LAST_VALUE()
-- :Returns the value of the specified expression with respect to the last row in the window frame.

-- H/W:
-- 1) prev and next payment date for every customerNumber
-- 2) % growth in the payment from the last payment date for every customerNumber
-- % growth = (amount - prevPayment)/prevPayment * 100



























