USE day4;

#rows functions/horizontal functions
-- create a new value for each row of a table
#1. Date Functions
#2.String Functions
#3.Number functions
#4.Null handeling Functions
#5.Logical Functions

#1. Date Functions

SELECT NOW(),CURRENT_DATE(),CURRENT_TIME();

SELECT NOW(),DATE(NOW()),TIME(NOW()),
      YEAR(NOW()),QUARTER(NOW()),MONTH(NOW()),DAY(NOW()),WEEKDAY(NOW()),
      HOUR(NOW()),MINUTE(NOW()),SECOND(NOW());
      
      SELECT MONTHNAME(NOW()),DAYNAME(NOW());
      
      -- difference between dates
      SELECT TIMESTAMPDIFF(DAY,"2025-10-27","2025-01-30");
      SELECT TIMESTAMPDIFF(YEAR,"1990-10-30",CURRENT_DATE()) AS AGE;
      SELECT EMP_ID,HIRE_DATE,TIMESTAMPDIFF(YEAR,HIRE_DATE,CURRENT_DATE()) AS Expirience_in_years FROM myemp;
      
      
    -- add date/time intervals to the date
    SELECT CURRENT_DATE(),DATE_ADD(CURRENT_DATE(),INTERVAL 15 DAY),DATE_ADD(CURRENT_DATE(),INTERVAL -15 DAY);
    
    -- Units: SECOND,MINUTE,HOUR,DAY,WEEK,MONTH,QUARTER,YEAR,ETC
    
    #2. String Functions
     -- combine text values
    SELECT EMP_ID,FIRST_NAME,LOWER(FIRST_NAME),UPPER(FIRST_NAME),
          CONCAT(FIRST_NAME," ",LAST_NAME),UPPER(CONCAT(FIRST_NAME," ",LAST_NAME))
    FROM myemp;
    
    -- Replacing
    SELECT EMP_ID, JOB_ID,REPLACE(JOB_ID, "SA","SALES") FROM myemp;
    
    -- split column
    SELECT "ABC-123-YYY",SUBSTRING_INDEX("ABC-123-YYY","-",-2);
    SELECT EMP_ID,JOB_ID,
       SUBSTRING_INDEX(JOB_ID,"-",1)AS DEP_CODE,SUBSTRING_INDEX(JOB_ID,"-",-1) AS JOB_CODE
       FROM myemp;
       
       SELECT EMP_ID,HIRE_DATE,LEFT (MONTHNAME(HIRE_DATE),3) FROM myemp;
       
       
       #3. Number functions
       
       SELECT 12345.5674, ROUND(12345.5674,2),TRUNCATE(12345.5674,2);
       
       #4.NULL (represent missing values) handeling Functions
       -- 1.NULL/NOT NULL operator
	   -- 2.ISNULL()
       -- 3.IFNULL()
        -- 4.COALESCE()
        
	SELECT EMP_ID,EMAIL FROM myemp WHERE EMAIL IS NOT NULL;
    SELECT EMP_ID,EMAIL FROM myemp WHERE EMAIL IS NULL;
    
    SELECT EMP_ID,EMAIL,ISNULL(EMAIL), IFNULL(EMAIL, "--NOT Reported--"),COALESCE(EMAIL,"---")FROM myemp;
    
    SELECT COALESCE(NULL,"AAA",123,"ABC",NULL);
      
      
      
      
      
      
      