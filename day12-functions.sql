# Functions
/*
- Stored program that returns a single value.
- Accepts i/p value 		--> perform computations/ data manipulations 	--> returns a single value
- Can be
	1. DETERMINISTIC		--> returns same result for the same set of input parameters
    2. NON-DETERMINISTIC	--> returns different result for the same set of input parameters
*/

# Syntax
/*
DELIMITER //
CREATE FUNCTION fun_name(par1 d_type, ...)
RETURNS data_type
[NOT] DETERMINISTIC
BEGIN
		-- SQL statements
END //
DELIMITER ;
*/


USE day4;

DELIMITER //
CREATE FUNCTION fullname1(fn VARCHAR(50), ln VARCHAR(50))
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
     DECLARE fullN VARCHAR(100);
     SET fullN = CONCAT(fn," ",ln);
     RETURN fullN;
END //
DELIMITER ;

SELECT EMP_ID,fullname1(FIRST_NAME,LAST_NAME) AS EMP_NAME
FROM myemp;



-- 1. Create a function that takes credit limit of a customer and returns the customer level. 
-- Credit Limit > 50000  --> 'PLATINUM'
-- Credit Limit > 10000  --> 'GOLD'
-- OTHERWISE  --> 'SILVER'
-- call the function in select query

USE classicmodels;

DELIMITER //
CREATE FUNCTION customerlevel(climit DECIMAL(10,2))
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
     DECLARE clevel VARCHAR(100);
     SET clevel=
         CASE
             WHEN climit > 50000 THEN "PLATINIUM"
             WHEN climit > 10000 THEN "GOLD"
             ELSE "SILVER"
		 END;
	 RETURN clevel;
END //
DELIMITER ;

SELECT customerNumber,customerName,creditlimit,customerlevel(creditlimit)
from customers;

             








# Conditional Statement: execute statement(s) if and only if the specified condition is satisfied
/*

IF condition_
	THEN - statement(s);
ELSE - statement(s);
END IF;

*/

# LOOP statement: to execute a block of statements repeatedly based on a condition.
/*
label: LOOP
	...
	IF condition_
    THEN LEAVE label;
	...
END LOOP;
*/

-- H/W: 
-- 1. creating function to get employee name (firstName + lastName) 

DELIMITER //
CREATE PROCEDURE print_pattern()
BEGIN
	DECLARE row_num INT DEFAULT 5;
    DECLARE pattern VARCHAR(100);
    
    DROP TABLE IF EXISTS pattern_table;
    CREATE TABLE pattern_table (col VARCHAR(100));
    
    WHILE row_num >= 1 DO
		SET pattern = REPEAT("* ",row_num);
        INSERT INTO pattern_table VALUES (pattern);
        SET row_num = row_num - 1;
    END WHILE;
    
    SELECT * FROM pattern_table;

END //
DELIMITER ;

CALL print_pattern();
 
 
 
 
 
 
 
 
 
 
 
 








