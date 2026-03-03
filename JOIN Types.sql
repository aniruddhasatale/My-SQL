# Types Of Joins
-- 1) INNER JOIN	: matching rows from both tables
-- 2) OUTER JOIN	
-- 		a) LEFT OUTER JOIN/ LEFT JOIN	: all rows from left table & matching rows from right table
-- 		b) RIGHT OUTER JOIN/ RIGHT JOIN	: all rows from right table & matching rows from left table
-- 		c) FULL OUTER JOIN/ FULL JO		: all rows from both tables
-- 3) CROSS JOIN
-- 4) SELF JOIN	: a table joined to itself

use classicmodels;
# Examples
-- 1) get customers who placed orders
select customerNumber, customerName,city,phone,orderNumber
from customers right join orders using(customerNumber);

select customerNumber, customerName,city,phone,orderNumber
from customers inner join orders using(customerNumber);

-- 2) get all custromers and orders placed, if any

select customerNumber, customerName,city,phone,orderNumber
from customer left join orders using(customerNumber);

select customerNumber, customerName,city,phone,orderNumber
from orders right join customers using(customerNumber);

-- 3) get customers without orders
select customerNumber, customerName,city,phone,orderNumber
from customers left join orders using(customerNumber)
where orderNumber is null;

use day8;
-- CROSS JOIN
select * from accessories,electroncs_items;

select *, a.price + e.price as total_price 
from accessories as a , electronics_items as e;

use day4;
-- self join
-- display emp_id, emp_name, mgr_id & mgr_name

SELECT 
emp.emp_id,
emp.first_name as emp_name,
emp.mgr_id,
mgr.first_name as mgr_name
from myemp as emp join myemp as mgr on emp.mgr_id = mgr.emp_id;

-- display employee details (emp_id, emp_name) and manager details (mgr_id & mgr_name), if any
SELECT 
emp.emp_id,
emp.first_name as emp_name,
emp.mgr_id,
mgr.first_name as mgr_name
from myemp as emp left join myemp as mgr on emp.mgr_id = mgr.emp_id;

-- display employees earning more than managers
SELECT 
emp.emp_id,
emp.first_name as emp_name,
emp.salary as emp_salary,
emp.mgr_id,
mgr.first_name as mgr_name,
mgr.salary as mgr_salary
from myemp as emp left join myemp as mgr on emp.mgr_id = mgr.emp_id
where emp.salary > mgr.salary;
















