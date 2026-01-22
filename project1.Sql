CREATE DATABASE projects;
USE projects;

-- Q1 --
CREATE TABLE IF NOT EXISTS customers(
    Customer_Id INTEGER PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(50));

INSERT INTO customers (customer_id, name, email, address)
VALUES
(1, 'Alice', 'aarav.patel@gmail.com', 'Ahmedabad, Gujarat'),
(2, 'Neha Sharma', 'neha.sharma@gmail.com', 'Jaipur, Rajasthan'),
(3, 'Rohan Mehta', 'rohan.mehta@gmail.com', 'Mumbai, Maharashtra'),
(4, 'Priya Verma', 'priya.verma@gmail.com', 'Indore, Madhya Pradesh'),
(5, 'Kunal Singh', 'kunal.singh@gmail.com', 'Delhi, India');
SELECT * FROM customers;

UPDATE customers
SET Address = "Surat, Gujarat"
WHERE id = 3;

DELETE FROM customers
WHERE id = 4;

SELECT * FROM customers
WHERE name = "ALice";

-- Q2 --

CREATE TABLE IF NOT EXISTS orders(
    Order_Id INTEGER,
    Customer_Id INTEGER,
    Order_Date DATE,
    Total_Amount INTEGER);

INSERT INTO orders (order_id, customer_id, order_date, total_amount)
VALUES
(101, 1, '2025-01-01', 2500.00),
(102, 2, '2025-01-02', 1800.50),
(103, 3, '2025-01-13', 3200.75),
(104, 1, '2025-01-04', 1500.00),
(105, 4, '2025-01-05', 4200.00);

SELECT * FROM orders;

UPDATE orders
SET Total_Amount = 3000
WHERE Order_Id = 101;

DELETE FROM orders
WHERE Order_Id = 103;

SELECT * FROM orders
WHERE order_date >= CURRENT_DATE - INTERVAL 30 DAY;

SELECT * FROM orders
WHERE Total_Amount (SELECT MAX(Total_Amount) AS highest_order_amount),
    (SELECT MIN(Total_Amount) AS lowest_order_amount),
    (SELECT AVG(Total_Amount) AS average_order_amount);


-- Q3 --
CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INTEGER);

INSERT INTO products (product_id, product_name, price, stock)
VALUES
(1, 'Laptop', 55000.00, 10),
(2, 'Mobile Phone', 18000.00, 25),
(3, 'Headphones', 1500.00, 0),
(4, 'Keyboard', 800.00, 15),
(5, 'Mouse', 500.00, 20);

SELECT * FROM products
ORDER BY price DESC;

UPDATE products
SET price = 1600.00
WHERE product_id = 3;

DELETE FROM products
WHERE stock = 0;

SELECT * FROM products
WHERE price BETWEEN 500 AND 2000;

SELECT * FROM products
WHERE price = (SELECT MAX(price) FROM products);

SELECT * FROM products
WHERE price = (SELECT MIN(price) FROM products);


-- Q4 --

CREATE TABLE IF NOT EXISTS order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2));

INSERT INTO order_details (order_details_id, order_id, product_id, quantity, subtotal)
VALUES
(1, 101, 1, 2, 110000.00),
(2, 101, 4, 1, 800.00),
(3, 102, 2, 1, 18000.00),
(4, 103, 3, 3, 4500.00),
(5, 104, 5, 2, 1000.00);

SELECT * FROM order_details
WHERE order_id = 101;

SELECT SUM(subtotal) AS total_revenue
FROM order_details;

SELECT product_id, SUM(quantity) AS total_quantity
FROM order_details
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 3;

SELECT COUNT(*) AS total_orders
FROM order_details
WHERE product_id = 1;