CREATE DATABASE project2;
USE DATABASE project2;
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE);
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Robert', 'Brown', 'robert.brown@email.com', '2022-08-10'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2023-01-25'),
(5, 'Michael', 'Wilson', 'michael.wilson@email.com', '2021-06-18'),
(6, 'Sophia', 'Taylor', 'sophia.taylor@email.com', '2023-04-05');

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-07-05', 320.00),
(104, 1, '2023-07-10', 180.25),
(105, 4, '2023-07-12', 450.60),
(106, 5, '2023-07-15', 275.40);

CREATE TABLE IF NOT EXISTS Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2));
INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'David', 'Miller', 'IT', '2019-07-11', 75000.00),
(4, 'Linda', 'Clark', 'Finance', '2018-10-05', 82000.00),
(5, 'James', 'Anderson', 'Sales', '2022-02-18', 48000.00),
(6, 'Karen', 'Thomas', 'HR', '2020-06-30', 60000.00);

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID

UNION

SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o 
ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));

SELECT *
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT OrderID, YEAR(OrderDate) AS OrderYear, 
MONTH(OrderDate) AS OrderMonth
FROM Orders;

SELECT OrderID, DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;

SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

SELECT REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;

SELECT UPPER(FirstName) AS FirstName_Upper,
LOWER(LastName) AS LastName_Lower
FROM Customers;

SELECT TRIM(Email) AS CleanEmail
FROM Customers;

SELECT OrderID, OrderDate,
SUM(TotalAmount) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Orders;

SELECT OrderID, TotalAmount,
RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

SELECT OrderID,TotalAmount,
       CASE
           WHEN TotalAmount >= 1000 THEN '10% Discount'
           WHEN TotalAmount > 500 THEN '5% Discount'
           ELSE 'No Discount'
       END AS Discount
FROM Orders;

SELECT EmployeeID,FirstName,Salary,
       CASE
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;

------------------------------THANK YOU-------------------------------