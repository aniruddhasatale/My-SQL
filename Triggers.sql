# Triggers
/*
- A stored program that is invoked automatically in response to an event associated with a table.
- A trigger can be activated on any DML statement - INSERT, UPDATE, DELETE
*/

# Syntax
/*
						CREATE TRIGGER trigger_name
						{BEFORE | AFTER} {INSERT | UPDATE| DELETE }
						ON table_name FOR EACH ROW
						trigger_body;
        
- Trigger action time:
	1. BEFORE: the trigger is invoked beforE each row is modified.
    2. AFTER: the trigger is invoked after each row is modified.
- Modifiers:
    1. OLD: the value of the columns BEFORE the DML has fired
    2. NEW: the value of the columns AFTER the DML has fired												*/



-- Trigger: Correct Negative Salary on INSERT

DELIMITER //
CREATE TRIGGER correctNegativeSalary
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
	IF NEW.salary < 0 THEN
		SET NEW.salary = ABS(NEW.salary);
	END IF;
END//
DELIMITER ;

INSERT INTO Employees(EmpID, Name, Salary) VALUES (11, 'Jish Sharma', -50000.00);
SELECT * FROM employees;


-- Trigger: Prevent salary decrease on UPDATE

DELIMITER //
CREATE TRIGGER preventSalaryDecrease
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
	IF NEW.salary < OLD.salary THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "Updated Salary Cannot be less than Old Salary!";
	END IF;
END //
DELIMITER ;

UPDATE employees 
SET salary = 20000 WHERE empid = 3;
SELECT * FROM employees;

-- Trigger: Log employee data on DELETE
DELIMITER //
CREATE TRIGGER logDeletedRecords
AFTER DELETE ON employees
FOR EACH ROW
BEGIN
	INSERT INTO employee_archive VALUES (OLD.empId, OLD.name, OLD.salary, NOW());
END //
DELIMITER ;

DELETE FROM employees WHERE empid = 3;

SELECT * FROM employees;
SELECT * FROM employee_archive;













