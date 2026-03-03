# Views (Saved Query)
/*
Virtual table created by the named query
Operated similar to base table but does not contain any data of its own
*/

USE day4;

SELECT EMP_ID ,SALARY FROM myemp ORDER BY SALARY DESC LIMIT 10;

# Commands
-- CREATE VIEW
CREATE VIEW top10emp AS 
SELECT EMP_ID ,SALARY FROM myemp ORDER BY SALARY DESC LIMIT 10;


-- ACCESS DATA FROM THE VIEW
SELECT * FROM top10emp;
SELECT emp_id FROM top10emp;
SELECT SUM(SALARY)FROM top10emp;


-- ALTER VIEW
ALTER VIEW top10emp AS
SELECT DEP_ID, EMP_ID ,SALARY FROM myemp ORDER BY SALARY DESC LIMIT 10;


-- DROP VIEW
DROP VIEW top10emp;





















