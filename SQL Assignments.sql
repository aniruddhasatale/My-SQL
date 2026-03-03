-- Q1. SELECT clause with WHERE, AND, DISTINCT, Wild Card (LIKE)

-- a.	Fetch the employee number, first name and last name of those employees who are working as Sales Rep reporting to employee with employeenumber 1102 (Refer employee table)
USE CLASSICMODELS;
SELECT * FROM EMPLOYEES;
SELECT EMPLOYEENUMBER,FIRSTNAME,LASTNAME
FROM EMPLOYEES
WHERE JOBTITLE = "SALES REP" AND REPORTSTO = 1102;

-- b.	Show the unique productline values containing the word cars at the end from the products table.
USE CLASSICMODELS;
SELECT * FROM PRODUCTS;
SELECT DISTINCT PRODUCTLINE 
FROM PRODUCTS
WHERE PRODUCTLINE LIKE "%CARS";


-- Q2. CASE STATEMENTS for Segmentation

-- a. Using a CASE statement, segment customers into three categories based on their country:(Refer Customers table)
--                        "North America" for customers from USA or Canada
--                       "Europe" for customers from UK, France, or Germany
-- 					"Other" for all remaining countries
--     Select the customerNumber, customerName, and the assigned region as "CustomerSegment".
 USE CLASSICMODELS;
 SELECT * FROM CUSTOMERS;
SELECT CUSTOMERNUMBER,CUSTOMERNAME,
CASE
WHEN COUNTRY=  "FRANCE" OR "GERMANY" OR "UK" THEN "Europe"
WHEN COUNTRY= "USA" OR "CANADA" THEN "North America"
ELSE "Other" 
END AS CUSTOMERSEGMENT
FROM CUSTOMERS;

-- Q3. Group By with Aggregation functions and Having clause, Date and Time functions

-- a.	Using the OrderDetails table, identify the top 10 products (by productCode) with the highest total order quantity across 
-- all orders.

USE CLASSICMODELS;
SELECT * FROM ORDERDETAILS;
SELECT PRODUCTCODE, SUM(QUANTITYORDERED) AS TOTAL_QUANTITY
FROM ORDERDETAILS
GROUP BY PRODUCTCODE
ORDER BY TOTAL_QUANTITY DESC LIMIT 10;

-- b.	Company wants to analyse payment frequency by month. Extract the month name from the payment date to count the 
-- total number of payments for each month and include only those months with a payment count exceeding 20. Sort the results
-- by total number of payments in descending order.  (Refer Payments table). 
USE CLASSICMODELS;
SELECT * FROM PAYMENTS;

SELECT MONTHNAME(PAYMENTDATE) AS PAYMENT_MONTH, COUNT(CHECKNUMBER) AS NUM_PAYMENT
FROM PAYMENTS
GROUP BY PAYMENT_MONTH
HAVING NUM_PAYMENT > 20
ORDER BY NUM_PAYMENT DESC;

-- Q4. CONSTRAINTS: Primary, key, foreign key, Unique, check, not null, default

-- Create a new database named and Customers_Orders and add the following tables as per the description

-- a.	Create a table named Customers to store customer information. Include the following columns:

-- customer_id: This should be an integer set as the PRIMARY KEY and AUTO_INCREMENT.
-- first_name: This should be a VARCHAR(50) to store the customer's first name.
-- last_name: This should be a VARCHAR(50) to store the customer's last name.
-- email: This should be a VARCHAR(255) set as UNIQUE to ensure no duplicate email addresses exist.
-- phone_number: This can be a VARCHAR(20) to allow for different phone number formats.

-- Add a NOT NULL constraint to the first_name and last_name columns to ensure they always have a value.
USE CUSTOMERS_ORDERS;
CREATE DATABASE Customers_Orders;

CREATE TABLE Customers(
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20)
);

-- b.	Create a table named Orders to store information about customer orders. Include the following columns:

-- order_id: This should be an integer set as the PRIMARY KEY and AUTO_INCREMENT.
-- customer_id: This should be an integer referencing the customer_id in the Customers table  (FOREIGN KEY).
-- order_date: This should be a DATE data type to store the order date.
-- total_amount: This should be a DECIMAL(10,2) to store the total order amount.
     	
-- Constraints:
-- a)	Set a FOREIGN KEY constraint on customer_id to reference the Customers table.
-- b)	Add a CHECK constraint to ensure the total_amount is always a positive value.
USE CUSTOMERS_ORDERS;
CREATE TABLE ORDERS
(ORDER_ID INT AUTO_INCREMENT PRIMARY KEY,
CUSTOMER_ID INT ,
ORDER_DATE DATE,
TOTAL_AMOUNT DECIMAL(10,2) CHECK (TOTAL_AMOUNT >0),
CONSTRAINT fk_customer
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );

-- Q5. JOINS
-- a. List the top 5 countries (by order count) that Classic Models ships to. (Use the Customers and Orders tables)

USE CLASSICMODELS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

SELECT COUNTRY ,COUNT(ORDERNUMBER) AS ORDER_COUNT
FROM CUSTOMERS JOIN ORDERS USING (CUSTOMERNUMBER)
GROUP BY COUNTRY
ORDER BY ORDER_COUNT DESC LIMIT 5;

-- Q6. SELF JOIN
-- a. Create a table project with below fields.

-- ●	EmployeeID : integer set as the PRIMARY KEY and AUTO_INCREMENT.
-- ●	FullName: varchar(50) with no null values
-- ●	Gender : Values should be only ‘Male’  or ‘Female’
-- ●	ManagerID: integer 

USE CUSTOMERS_ORDERS;
CREATE TABLE PROJECT
(EMPLOYEE_ID INT AUTO_INCREMENT PRIMARY KEY,
FULLNAME VARCHAR(50) NOT NULL,
GENDER VARCHAR (10) CHECK (GENDER IN("MALE","FEMALE")),
MANAGER_ID INT );

INSERT INTO PROJECT VALUES
(1,"Pranaya","Male",3),
(2,"Priyanka","Female",1),
(3,"Preety","Female",null),
(4,"Anurag","Male",1),
(5,"Sabmit","Male",1),
(6,"Rajesh","Male",3),
(7,"Hina","Female",3);

SELECT * FROM PROJECT;

SELECT 
E.FULLNAME AS EMPLOYEE_NAME,
M.FULLNAME AS MANAGER_NAME
FROM PROJECT AS E JOIN PROJECT AS M ON E.EMPLOYEE_ID = M.MANAGER_ID;


-- Q7. DDL Commands: Create, Alter, Rename
-- a. Create table facility. Add the below fields into it.
-- ●	Facility_ID
-- ●	Name
-- ●	State
-- ●	Country
-- i) Alter the table by adding the primary key and auto increment to Facility_ID column.
-- ii) Add a new column city after name with data type as varchar which should not accept any null values.

USE CUSTOMERS_ORDERS;
CREATE TABLE FACILITY
(FACILITY_ID INT NOT NULL ,
NAME VARCHAR(100),
STATE VARCHAR (100) ,
COUNTRY VARCHAR(100));

ALTER TABLE FACILITY MODIFY COLUMN FACILITY_ID INT AUTO_INCREMENT NOT NULL PRIMARY KEY ;

ALTER TABLE FACILITY ADD COLUMN CITY VARCHAR(100) NOT NULL AFTER NAME;

DESCRIBE FACILITY;

-- Q8. Views in SQL
-- a. Create a view named product_category_sales that provides insights into sales performance by product category. This view should include the following information:
-- productLine: The category name of the product (from the ProductLines table).
-- total_sales: The total revenue generated by products within that category
-- (calculated by summing the orderDetails.quantity * orderDetails.priceEach for each product in the category).
-- number_of_orders: The total number of orders containing products from that category.
-- (Hint: Tables to be used: Products, orders, orderdetails and productlines)

CREATE VIEW PRODUCT_CATEGORY_SALES AS 
SELECT PRODUCTLINE, SUM(QUANTITYORDERED*PRICEEACH) AS TOTAL_SALES , COUNT( DISTINCT ORDERNUMBER) AS NUMBER_OF_ORDERS 
FROM productlines JOIN PRODUCTS USING (PRODUCTLINE) 
  JOIN ORDERDETAILS USING (PRODUCTCODE)
  JOIN ORDERS USING (ORDERNUMBER)
  GROUP BY productLine;

SELECT * FROM PRODUCT_CATEGORY_SALES;

-- Q9. Stored Procedures in SQL with parameters

-- a. Create a stored procedure Get_country_payments which takes in year and country as inputs and gives year wise, country wise total amount as an output. 
-- Format the total amount to nearest thousand unit (K)
-- Tables: Customers, Payments

USE CLASSICMODELS;
DELIMITER //
CREATE PROCEDURE GET_COUNTRY_PAYMENTS()
BEGIN
SELECT YEAR(PAYMENTDATE) AS _YEAR, COUNTRY, CONCAT(LEFT(SUM(AMOUNT),3),"K")
FROM CUSTOMERS JOIN PAYMENTS USING (CUSTOMERNUMBER)
GROUP BY _YEAR,COUNTRY;
END //
DELIMITER ;

CALL GET_COUNTRY_PAYMENTS();

-- Q10. Window functions - Rank, dense_rank, lead and lag

-- a) Using customers and orders tables, rank the customers based on their order frequency

USE CLASSICMODELS;

SELECT *,RANK() OVER (ORDER BY TOTAL_COUNT DESC) AS _RANK
FROM
(SELECT CUSTOMERNAME,COUNT(ORDERNUMBER) AS TOTAL_COUNT
FROM CUSTOMERS JOIN ORDERS USING (CUSTOMERNUMBER)
GROUP BY CUSTOMERNAME
ORDER BY TOTAL_COUNT DESC) AS T1;

-- b) Calculate year wise, month name wise count of orders and year over year (YoY) percentage change.
-- Format the YoY values in no decimals and show in % sign.
-- Table: Orders

USE CLASSICMODELS;

SELECT YEAR(ORDERDATE) AS ORDER_YEAR,MONTHNAME(ORDERDATE) AS ORDER_MONTH,COUNT(ORDERNUMBER) AS ORDER_COUNT,
CONCAT(
ROUND(
(COUNT(ORDERNUMBER)-
LAG(COUNT(ORDERNUMBER),1)OVER(ORDER BY YEAR(ORDERDATE)))
/LAG(COUNT(ORDERNUMBER),1)OVER(ORDER BY YEAR(ORDERDATE))*100,0),"%") AS YOY_CHANGE
FROM ORDERS
GROUP BY ORDER_YEAR,ORDER_MONTH;

-- Q11.Subqueries and their applications

-- a. Find out how many product lines are there for which the buy price value is greater than the average of buy price value.
-- Show the output as product line and its count.

SELECT PRODUCTLINE,COUNT(PRODUCTLINE)
FROM PRODUCTS
WHERE BUYPRICE> (SELECT AVG(BUYPRICE) FROM PRODUCTS)
GROUP BY PRODUCTLINE;

-- Q12. ERROR HANDLING in SQL
    -- Create the table Emp_EH. Below are its fields.
-- ●	EmpID (Primary Key)
-- ●	EmpName
-- ●	EmailAddress
-- Create a procedure to accept the values for the columns in Emp_EH. Handle the error using exception handling concept. Show the message as “Error occurred” in case of anything wrong.
-- 1. Create table
DROP TABLE IF EXISTS Emp_EH;
CREATE TABLE Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    EmailAddress VARCHAR(100)
);

-- 2. Create stored procedure with handler
DROP PROCEDURE IF EXISTS Insert_Emp_EH;
DELIMITER //
CREATE PROCEDURE Insert_Emp_EH(
  IN p_EmpID INT,
  IN p_EmpName VARCHAR(50),
  IN p_EmailAddress VARCHAR(100)
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    -- On any SQL error, return the message
    SELECT 'Error occurred' AS Message;
  END;

  INSERT INTO Emp_EH (EmpID, EmpName, EmailAddress)
  VALUES (p_EmpID, p_EmpName, p_EmailAddress);

  SELECT 'Record inserted successfully' AS Message;
END;
//
DELIMITER ;

-- 3. Test
CALL Insert_Emp_EH(101, 'Amit Kumar', 'amit@gmail.com');
-- Call again with same EmpID to trigger the handler:
CALL Insert_Emp_EH(101, 'Amit Kumar', 'amit@gmail.com');

-- Q13. TRIGGERS
-- Create the table Emp_BIT. Add below fields in it.
-- ●	Name
-- ●	Occupation
-- ●	Working_date
-- ●	Working_hours

-- Insert the data as shown in below query.
-- INSERT INTO Emp_BIT VALUES
-- ('Robin', 'Scientist', '2020-10-04', 12),  
-- ('Warner', 'Engineer', '2020-10-04', 10),  
-- ('Peter', 'Actor', '2020-10-04', 13),  
-- ('Marco', 'Doctor', '2020-10-04', 14),  
-- ('Brayden', 'Teacher', '2020-10-04', 12),  
-- ('Antonio', 'Business', '2020-10-04', 11);  
 
-- Create before insert trigger to make sure any new value of Working_hours, if it is negative, then it should be inserted as positive.

	CREATE TABLE EMP_BIT 
    (NAME VARCHAR(50),
    OCCUPATION VARCHAR(50),
    WORKING_DATE VARCHAR(50),
    WORKING_HOURS INT);
    
    INSERT INTO Emp_BIT VALUES
('Robin', 'Scientist', '2020-10-04', 12),  
('Warner', 'Engineer', '2020-10-04', 10),  
('Peter', 'Actor', '2020-10-04', 13),  
('Marco', 'Doctor', '2020-10-04', 14),  
('Brayden', 'Teacher', '2020-10-04', 12),  
('Antonio', 'Business', '2020-10-04', 11);  

SELECT * FROM EMP_BIT;

DELIMITER //
CREATE TRIGGER correctNegativeWorkingHours
BEFORE INSERT ON EMP_BIT
FOR EACH ROW
BEGIN
	IF NEW.WORKING_HOURS < 0 THEN
		SET NEW.WORKING_HOURS = ABS(NEW.WORKING_HOURS);
	END IF;
END//
DELIMITER ;

INSERT INTO Emp_BIT VALUES
('Ron', 'Sientist', '2020-01-04', -12);

SELECT * FROM EMP_BIT;