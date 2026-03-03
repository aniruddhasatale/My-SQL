CREATE DATABASE constraints_demo;
USE constraints_demo;

CREATE TABLE department (
    did INT PRIMARY KEY,
    dname VARCHAR(100) NOT NULL,
    Location VARCHAR(100) DEFAULT "Mumbai",
    emp_count INT CHECK(emp_count BETWEEN 50 AND 150),
    phone INT UNIQUE
);

INSERT INTO department VALUES (101,"A","pune",75,9999993);
INSERT INTO department VALUES (102,"B","mumbai",75,9999996);
INSERT INTO department VALUES (103,"C","nashik",75,9999998);
INSERT INTO department VALUES (102,NULL,"A","pune",75,999999);
INSERT INTO department VALUES (102,"B","pune",200,999999);
INSERT INTO department VALUES (102,"B","pune",120,999999);
INSERT INTO department VALUES (102,"B","pune",120,777777);