
-- ==========================================
-- WEEK 2 DATA ANALYST PROJECT
-- SQL FOR DATA ANALYSIS
-- ==========================================

-- 1. CREATE DATABASE

CREATE DATABASE IF NOT EXISTS week2_sales_project;

USE week2_sales_project;


-- 2. CREATE CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);


-- 3. INSERT CUSTOMER DATA

INSERT INTO customers VALUES
(1, 'Amit', 'Mumbai', 'amit@gmail.com'),
(2, 'Neha', 'Pune', 'neha@gmail.com'),
(3, 'Ravi', 'Nashik', 'ravi@gmail.com'),
(4, 'Pooja', 'Dhule', 'pooja@gmail.com'),
(5, 'Rahul', 'Mumbai', 'rahul@gmail.com');


-- 4. CREATE ORDERS TABLE

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    product VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- 5. INSERT ORDER DATA

INSERT INTO orders VALUES
(101, 1, '2026-01-10', 'Laptop', 'Electronics', 1, 50000),
(102, 2, '2026-01-12', 'Shirt', 'Clothing', 2, 2000),
(103, 3, '2026-01-15', 'Mobile', 'Electronics', 1, 20000),
(104, 1, '2026-02-01', 'Shoes', 'Clothing', 1, 3000),
(105, 4, '2026-02-05', 'Rice', 'Grocery', 5, 2500),
(106, 5, '2026-02-10', 'Laptop', 'Electronics', 1, 45000),
(107, 2, '2026-02-15', 'Rice', 'Grocery', 3, 1500),
(108, 3, '2026-03-01', 'Shoes', 'Clothing', 2, 6000),
(109, 4, '2026-03-05', 'Mobile', 'Electronics', 1, 18000),
(110, 5, '2026-03-10', 'Shirt', 'Clothing', 3, 3000);


-- 6. BASIC SELECT QUERIES

SELECT * FROM customers;

SELECT * FROM orders;


-- 7. WHERE CONDITION

SELECT *
FROM customers
WHERE city = 'Mumbai';

SELECT *
FROM orders
WHERE amount > 10000;


-- 8. ORDER BY

SELECT *
FROM orders
ORDER BY amount DESC;

SELECT *
FROM orders
ORDER BY amount ASC;


-- 9. LIMIT - TOP 5 ORDERS

SELECT *
FROM orders
ORDER BY amount DESC
LIMIT 5;


-- 10. AGGREGATE FUNCTIONS

SELECT SUM(amount) AS Total_Sales
FROM orders;

SELECT AVG(amount) AS Average_Order_Value
FROM orders;

SELECT COUNT(*) AS Total_Orders
FROM orders;

SELECT MAX(amount) AS Highest_Order,
       MIN(amount) AS Lowest_Order
FROM orders;


-- 11. GROUP BY CATEGORY

SELECT category,
       SUM(amount) AS Total_Sales
FROM orders
GROUP BY category;


-- 12. COUNT ORDERS BY CATEGORY

SELECT category,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY category;


-- 13. AVERAGE SALES BY CATEGORY

SELECT category,
       AVG(amount) AS Average_Sales
FROM orders
GROUP BY category;


-- 14. HAVING CLAUSE

SELECT category,
       SUM(amount) AS Total_Sales
FROM orders
GROUP BY category
HAVING SUM(amount) > 10000;


-- 15. INNER JOIN

SELECT
    customers.customer_name,
    customers.city,
    orders.order_id,
    orders.product,
    orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;


-- 16. LEFT JOIN

SELECT
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;


-- 17. RIGHT JOIN

SELECT
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;


-- 18. SUBQUERY - HIGHEST ORDER

SELECT *
FROM orders
WHERE amount = (
    SELECT MAX(amount)
    FROM orders
);


-- 19. ORDERS ABOVE AVERAGE VALUE

SELECT *
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);


-- 20. CASE STATEMENT

SELECT
    order_id,
    amount,
    CASE
        WHEN amount >= 30000 THEN 'High'
        WHEN amount >= 10000 THEN 'Medium'
        ELSE 'Low'
    END AS Order_Category
FROM orders;


-- 21. TOP CUSTOMERS

SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders,
    SUM(o.amount) AS Total_Spending,
    AVG(o.amount) AS Average_Order_Value
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spending DESC;


-- 22. FINAL SALES SUMMARY

SELECT
    category,
    COUNT(*) AS Number_of_Orders,
    SUM(amount) AS Total_Revenue,
    AVG(amount) AS Average_Revenue
FROM orders
GROUP BY category
ORDER BY Total_Revenue DESC;


-- PROJECT COMPLETED
SELECT 'Week 2 SQL Project Completed' AS Project_Status;
