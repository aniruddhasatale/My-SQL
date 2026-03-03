# Stored Procedure
/* 
Predefined, reusable sequence of SQL statements stored and executed as a single unit
Consist of a 
	1. Name - to refer for reuse 
	2. Parameter list -  to pass values and get results back
	3. Body - having SQL statements separated by semicolons(;)
Implements business logic, performs database operations, automates tasks
Use:
-- Reusability 
-- Abstraction 
*/

# Types of Stored Procedures
-- 1. Simple Stored Procedure
-- 2. Procedure with IN parameter
-- 3. Procedure with OUT parameter
-- 4. Procedure with INOUT parameter

# Variables
-- Named data object that store data values are used to pass values from one statement to another.
-- Value of an user-defined varibale can be changed during procedure execution.
-- Steps to use Variables inside stored program
	-- 1. Declaring Variables 	--> DECLARE variable_name data-type DEFAULT default_value;
    -- 2. Assigning Values	  	--> SET variable_name = value;
  
-- To use Variables outside the stored program
  -- SET @VAR_NAME = 2;
  
# Parameters
-- temporary variables that holds the arguement passed and/or return value
-- Modes of parameter
	-- 1. IN	-> to pass an input/arguement to stored procedure
	-- 2. OUT	-> to return back value from the stored procedure to the calling statement
    -- 3. INOUT	-> combination of IN and OUT parameter
 
 USE classicmodels;
# Examples:
-- 1. Create an procedure that displays the employee details

DELIMITER //
CREATE PROCEDURE getDetails()
BEGIN
    SELECT * FROM 	employees;
 END //
 DELIMITER 

CALL getDetails();

-- 2. Create a procedure to get the employee details for a given employee number.
-- 1002, 1056, 1076, 1088

DELIMITER //
CREATE PROCEDURE getEmpDetails2(IN eid1  INT ,IN eid2 INT)
BEGIN
     SELECT * FROM employees
     WHERE employeeNumber IN (eid1, eid2);
     END //
DELIMITER ;

CALL getEmpDetails2(1002,1056);

-- 3. Create a procedure that returns employeecount for a given office location
-- USA, France, Japan, Australia ,UK

 DELIMITER //
CREATE PROCEDURE getEmpCount(IN loc VARCHAR(50), OUT empcount INT)
BEGIN
    SELECT COUNT (employeeNumber) INTO empcount
    FROM employees JOIN offices USING(officecode)
    WHERE country = loc;
END //
DELIMITER ;


CALL getEmpCount("japan",@ecount);
SELECT @ecount;

DROP PROCEDURE getEmpCount;

DELIMITER //
CREATE PROCEDURE getEmpCount1(IN loc VARCHAR(50), OUT empcount INT)
BEGIN
    SELECT COUNT(employeeNumber) INTO empcount
    FROM employees JOIN offices USING(officecode)
    WHERE country = loc;
END //
DELIMITER ;

CALL getEmpCount1("japan",@ecount);
SELECT @ecount;

-- 4. 
-- create a procedure that takes emp number as input and provides manager emp number as out
DELIMITER //
CREATE PROCEDURE getMgrID(INOUT id INT)
BEGIN
     SELECT reportsTo INTO id
     FROM employees
     WHERE employeeNumber = id;
END //
DELIMITER ;

SET @eid =1702;
CALL getMgrID(@eid);
SELECT @eid;


-- day4 - myemp
-- H/W:
-- 1. create procedure to get employee experience


DELIMITER //
CREATE PROCEDURE GETEMPEXP()
BEGIN
	SELECT TIMESTAMPDIFF(YEAR,HIRE_DATE,CURRENT_DATE) AS EMPLOYEE_EXPERIENCE
    FROM MYEMP;
END //
DELIMITER ;

CALL  GETEMPEXP();









































