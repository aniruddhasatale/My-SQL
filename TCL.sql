# TCL : Transaction Control Langugae
/*
-- A single unit of work in a database is formed after 
   the consecutive execution of commands is known as a transaction
-- TCL commands help to manage the transactions that take place 
   in a database.
-- Ensure the database never contains the result of partial operations.
*/



# TCL Commands:
-- TRANSACTION
-- COMMIT  --> to save the changes made to the database permanently
-- ROLLBACK --> reverting the changes
-- SAVEPOINT

SELECT * FROM students;

INSERT INTO students VALUES (4, 'AB', 23, 'MySQL', 'M');
INSERT INTO students VALUES (5, 'AB', 23, 'MYSQL', 'M');

START TRANSACTION;        -- starts transection

INSERT INTO students VALUES (6, 'AB', 23, 'MySQL', 'M');
INSERT INTO students VALUES (7, 'AB', 23, 'MYSQL', 'M');
ROLLBACK;               -- end transection: + changes are undone

START TRANSACTION;

INSERT INTO students VALUES (6, 'AB', 23, 'MySQL', 'M');
INSERT INTO students VALUES (7, 'AB', 23, 'MYSQL', 'M');
 COMMIT;                 -- end transection: + changes are saved parmanentaly
 
 START TRANSACTION;
INSERT INTO students VALUES (8, 'AB', 23, 'MySQL', 'M');
INSERT INTO students VALUES (9, 'AB', 23, 'MYSQL', 'M');
SAVEPOINT S1;

 START TRANSACTION;
INSERT INTO students VALUES (10, 'AB', 23, 'MySQL', 'M');
INSERT INTO students VALUES (11, 'AB', 23, 'MYSQL', 'M');
SAVEPOINT S2;
INSERT INTO students VALUES (12, 'AB', 23, 'MYSQL', 'M');
ROLLBACK TO S2;
SELECT * FROM students;



















































































