# Joins: Fetch data from more than one tables

-- customers(id, phone no, city) -(customerNumber)- orders(id)
select customerNumber,phone,city,orderNumber
from customers join orders using (customerNumber);

select customerNumber,phone,city,orderNumber
from customers inner join orders using (customerNumber);

-- payments ( check no, payment date) - customers (name, phone)
select checkNumber,paymentDate, customerName,phone
from customers join payments using (customerNumber);

-- task: fetch all columns from employees & offices table
select * from employees join offices using (officeCode);

-- customers -(salesRepEmployeeNumber)-(employeeNumber)- employees
select *
from customers as c join employees as e on c.salesRepEmployeeNumber = e.employeeNumber;

# Examples:
-- 1) employees count per country
select country ,count(employeeNumber) as emp_count
from offices join employees using (officeCode)
group by country;

-- 2) payments per customer name
-- customers - (customerNumber)-payments
select customername,count(checkNumber) as payments
from customers join payments using (customerNumber)
group by customerName;

select customername,count(checkNumber) as payments
from customers join payments using (customerNumber)
group by customerName
having payments > 5;

-- 3) orders per country and state
select 
country,ifnull(state,"Not Reported") as state , count(orderNumber) as order_count
from customers join orders using (customerNumber)
group by country,state;

-- 4) get customernumber, customername, city, phone, ordernumber, order status of customers, 
-- whos orders are disputed or on hold.
-- customers -(customerNumber)-orders
 select customerNumber, customerName,city,phone,ordernumber,status
 from customers join orders using (customerNumber)
 where status in ("Disputed","On Hold");
 
-- 5) get customernumber, customerName and total purchase
-- customers -(customerNumber)-orders-(orderNumber)- orderdetails
select customerNumber,customerName,sum(quantityOrdered * priceEach) as total_purchase
from customers
join orders using (customerNumber)
join orderdetails using (orderNumber)
group by customerNumber ,customerName;

-- 6) top 5 customers by total purchase
select customerNumber,customerName,sum(quantityOrdered * priceEach) as total_purchase
from customers
join orders using (customerNumber)
join orderdetails using (orderNumber)
group by customerNumber ,customerName
order by total_purchase desc
limit 5;

select customerNumber,customerName,sum(quantityOrdered * priceEach) as total_purchase
from customers
join orders using (customerNumber)
join orderdetails using (orderNumber)
where country = "France"
group by customerNumber ,customerName
order by total_purchase desc
limit 5;

-- TASK:

use classicmodels;
-- productLine, products by total quantity sold
-- product -(productCode)-orderdetails
select productName,productline ,sum(quantityOrdered) as total_quantity
from products
join orderdetails using (productCode)
GROUP BY productName,productline;

-- top 5 most sold products
-- product -(productCode)-orderdetails
select productName,sum(quantityOrdered) as total_quantity
from products
join orderdetails using (productCode)
GROUP BY productName
order by total_quantity desc
limit 5;








































