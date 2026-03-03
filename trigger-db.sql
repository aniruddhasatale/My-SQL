CREATE DATABASE trigger_demo;
USE trigger_demo;
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(100),
    Salary DECIMAL(10,2)
);

INSERT INTO Employees (EmpID, Name, Salary) VALUES
(1, 'Amit Sharma', 50000.00),
(2, 'Neha Verma', 60000.00),
(3, 'Raj Patel', 55000.00),
(4, 'Simran Kaur', 45000.00),     
(5, 'Vikas Gupta', 52000.00),
(6, 'Anjali Mishra', 47000.00),
(7, 'Ravi Singh', 65000.00),
(8, 'Pooja Mehta', 38000.00),    
(9, 'Suresh Yadav', 58000.00),
(10, 'Meena Joshi', 49000.00);

CREATE TABLE Employee_Archive (
    EmpID INT,
    Name VARCHAR(100),
    Salary DECIMAL(10,2),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
