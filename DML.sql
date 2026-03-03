# DML : Data Manipulation Language


CREATE DATABASE IF NOT EXISTS dml_demo;
USE dml_demo;

-- Create tables
CREATE TABLE IF NOT EXISTS employees (
	emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    hire_date DATE,
    dept_id INT
);

-- insert rows
INSERT INTO employees VALUES
(1, "John Doe", "2025-05-12", 102),
(2, "Jane Smith", "2025-05-13", 101),
(3, "Michael Johnson", "2025-04-14", 102),
(4, "David Wilson", "2025-05-15", 101);

ALTER TABLE employees ADD COLUMN email VARCHAR(100) AFTER emp_name;

-- INSERT 
/*
-- Used to insert the data in specified columns of a table.
-- The data must be passed in the same order as 
   the order of columns in the table.
*/
INSERT INTO employees(emp_id,emp_name,email,dept_id)
VALUES (5, "xyz","xyz@domain.com",101);

SELECT * FROM employees;


-- UPDATE
/*
-- This command is used to modify/change the data of the existing columns of a table.
-- We should make sure to use the WHERE clause which acts like a filter in sql. 
   Using this clause we mention the specific row/rows of a table.
-- If we don’t write a WHERE clause then the UPDATE command modifies all the rows of a table.
*/
-- single updation in a row
update employees
set dept_id =103
where emp_id =1;

-- update multiple rows
update employees
SET hire_date = "2025-10-17"
WHERE dept_id = 101;

SET SQL_SAFE_UPDATES = 0;

-- multiple updations in a row
update employees
SET dept_id = 103, emp_name = "abc"
WHERE emp_id = 3;

select * from employees;

-- update all rows
update employees
SET email =concat("emp",emp_id,"@domain.com");

SELECT * FROM employees;
-- DELETE
/*
-- This command is used to delete the rows in a table.
-- We should make sure to use the WHERE clause here as well. 
   Using this clause we mention the specific row/rows of a table to be deleted.
-- If we don’t write the WHERE clause then DELETE command deletes all the rows of a table.
*/

delete from employees
where emp_id = 1;
 
 delete from employees
 where dept_id = 101;
 
 delete from employees;
 
 SELECT * FROM employees;





