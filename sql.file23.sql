-- create a function that will compute bonus of an employee
-- bonus = salary * 0.1

USE day4;

DELIMITER //
CREATE  FUNCTION  bonus (sal DECIMAL (10,2))
RETURNS  DECIMAL(10,2)
DETERMINISTIC
BEGIN
     DECLARE b DECIMAL(10,2);
     SET b = sal * 0.1;
     RETURN b;
END //
DELIMITER ;

SELECT EMP_ID,SALARY,bonus(SALARY) AS bonus FROM myemp;
     
      


