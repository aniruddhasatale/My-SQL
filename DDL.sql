
# DDL : Data Definition Language
/*
-- Used to create, modify and drop the database and its objects
-- The commands of Data Definition Language Deal with 
   how the data should exist in database.
*/

# Commands
-- CREATE : Create Database and Database Objects (Tables, etc)
-- DROP : Drop Database and Database objects
-- ALTER : Change the structure of database table
-- TRUNCATE : Empty table in an Database


/*																																	 
Table: employees												        
Columns:																
emp_id - (PK)															
emp_name - NOT NULL														
hire_date  															    
dept_id -															
+--------+-----------------+-------------+---------+			     
| emp_id | emp_Name   	   | hire_date   | dept_id |        		 
+--------+-----------------+-------------+---------+		    	 
| 1      | John Doe        | 2023-05-01  |	101    |				 
| 2      | Jane Smith      | 2023-05-02  |	102	   |				 
| 3      | Michael Johnson | 2023-05-03  |	101	   |				 				                             
| 4      | David Wilson    | 2023-05-05  |	102    |				      
+--------+-----------------+-------------+---------+  											
*/

# 1. CREATE Command
-- Create a Database
CREATE DATABASE IF NOT EXISTS ddl_demo;
use ddl_demo;

-- Create tables
CREATE TABLE IF NOT EXISTS  employee(
emp_id int primary key,
emp_name varchar(100) not null,
hire_date date,
dept_id int
);
-- insert rows
insert into employee values
(1, "John Doe", "2025-05-12", 102),
(2, "Jane Smith", "2025-05-13", 101),
(3, "Michael Johnson", "2025-04-14", 102),
(4, "David Wilson", "2025-05-15", 101);

select * from employee;

# 2. ALTER Command : changing the structure of a table
-- Add a new column to the table

 ALTER TABLE employee ADD COLUMN age INT;
 
 ALTER TABLE employee ADD COLUMN  emp_index INT FIRST;

 ALTER TABLE employee ADD COLUMN  email VARCHAR(100) AFTER emp_name;
 
 -- Remove existing column in the table
ALTER TABLE employee DROP COLUMN age;
ALTER TABLE employee DROP COLUMN emp_index;
-- Change the data type
DESCRIBE employee;
ALTER TABLE employee MODIFY COLUMN email VARCHAR(150) UNIQUE;


-- Rename a column
ALTER TABLE employee CHANGE COLUMN emp_id eid INT;
-- Rename a table
ALTER TABLE employee RENAME to emp_data;

select * from emp_data;
# 3. DROP Command

create database dummy;
use dummy;
create table table1(c1 int ,c2 int);
create table table2(c1 int ,c2 int);
create table table3(c1 int ,c2 int);

-- Drop table
 drop table table1;
 drop table table2,table3;

 
 
-- Drop database
 drop database dummy;
 


# 4. TRUNCATE  -- DROP TABLE + CREATE TABLE
 /*
TRUNCATE is a DDL command which deletes or removes all the records 
from the table. This command also removes the space allocated for 
storing the table records.
*/

use ddl_demo;
SELECT * FROM emp_data;

truncate emp_data;


-- DELETE : delete records from the table (DML)
-- TRUNCATE: delete all records from the table (DDL) -- DROP TABLE + CREATE TABLE












