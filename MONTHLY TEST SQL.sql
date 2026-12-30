CREATE DATABASE EmployeeDB;

USE EmployeeDB;

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(30)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    City VARCHAR(30),
    JoinDate DATE
);
INSERT INTO Department VALUES
(1,'IT'),
(2,'HR'),
(3,'Sales');

INSERT INTO Employee VALUES
(1, 'Asha', 1, 35000, 'Kochi', '2024-01-15'),
(2, 'Binu', 2, 28000, 'Calicut', '2023-06-10'),
(3, 'Charan', 1, 42000, 'Kochi', '2022-11-01'),
(4, 'Diya', 3, 30000, 'Thrissur', '2024-03-20'),
(5, 'Eshan', 3, 38000, 'Calicut', '2021-08-05'),
(6, 'Farah', 2, 32000, 'Kochi', '2025-02-12');

SELECT * FROM Employee;

SELECT *
FROM Employee
WHERE Salary > 30000;

SELECT *
FROM Employee
WHERE City = 'Kochi'
ORDER BY Salary DESC;

SELECT DepartmentID, COUNT(*) AS Total_Employees
FROM Employee
GROUP BY DepartmentID;

SELECT DepartmentID, AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY DepartmentID;

SELECT
    E.EmployeeName,
    D.DepartmentName,
    E.Salary
FROM Employee E
INNER JOIN Department D
ON E.DepartmentID = D.DepartmentID;

SELECT
    MAX(Salary) AS Highest_Salary,
    MIN(Salary) AS Lowest_Salary
FROM Employee;

# COSTOMER ORDER ANALYSIS
----------------------------
CREATE DATABASE CustomerDB;

USE CustomerDB;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    Status VARCHAR(20)
);
INSERT INTO Customer VALUES
(1, 'Nila' , 'kochi'),
(2, 'Arun' , 'Calicut'),
(3, 'Sara' , 'Kochi'), 
(4, 'Vivek' , 'Kannur');

INSERT INTO Orders VALUES 
(201, 1, '2025-01-10', 4500, 'Delivered'),
(202, 2, '2025-01-12', 2500, 'Pemding'),
(203, 1, '2025-02-05', 3200, 'Delivered'),
(204, 3, '2025-02-11', 7000, 'Cncelled'),
(205, 4, '2025-03-01', 1800, 'Delivered'),
(206, 2, '2025-03-08', 5200, 'Delivered');

SELECT * 
FROM Orders 
WHERE Status = 'Delivered';

SELECT * 
FROM Orders 
WHERE Amount BETWEEN 2000 AND 5000;

SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate,
    O.Amount,
    O.Status
FROM Customer C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;

SELECT
    C.CustomerName,
    SUM(O.Amount) AS Total_Amount
FROM Customer C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerName;

SELECT
    Status,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY Status;

SELECT C.*
FROM Customer C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

SELECT TOP 1
    C.CustomerName,
    SUM(O.Amount) AS Total_Amount
FROM Customer C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
ORDER BY Total_Amount DESC;