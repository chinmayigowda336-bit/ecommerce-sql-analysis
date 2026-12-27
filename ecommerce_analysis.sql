-- ====================================================================
-- E-Commerce Sales Analysis
-- Author: Chinmayi C Gowda
-- Tech: SQL (Tested on SQLite)
-- Description: Analyzing customer purchases, product sales,
--              revenue, repeat customers, and unsold products.
-- ====================================================================

-- 1. SCHEMA CREATION
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. SAMPLE DATA INSERTION
INSERT INTO customers (customer_id, customer_name, city, signup_date) VALUES
(1, 'Aditi Sharma', 'Bengaluru', '2024-01-15'),
(2, 'Rahul Verma', 'Mumbai', '2024-02-10'),
(3, 'Sneha Patel', 'Bengaluru', '2024-02-20'),
(4, 'Vikram Rao', 'Delhi', '2024-03-05'),
(5, 'Ananya Das', 'Hyderabad', '2024-03-18');

INSERT INTO products (product_id, product_name, category, price) VALUES
(101, 'Wireless Earbuds', 'Electronics', 2500.00),
(102, 'Smartwatch', 'Electronics', 6000.00),
(103, 'Running Shoes', 'Footwear', 3500.00),
(104, 'Denim Jacket', 'Apparel', 2800.00),
(105, 'Mechanical Keyboard', 'Electronics', 4500.00),
(106, 'Leather Backpack', 'Accessories', 3200.00); -- Unordered item

INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity) VALUES
(1001, 1, 101, '2024-03-01', 2),
(1002, 1, 102, '2024-03-10', 1),
(1003, 2, 103, '2024-03-12', 1),
(1004, 3, 101, '2024-03-15', 1),
(1005, 3, 105, '2024-03-20', 2),
(1006, 4, 104, '2024-03-22', 3),
(1007, 1, 105, '2024-03-25', 1),
(1008, 5, 102, '2024-03-28', 1);

-- ====================================================================
-- SQL ANALYSIS QUERIES
-- ====================================================================

-- Query 1: Total revenue by product category
-- Find which product categories earn the most revenue.
SELECT 
    p.category,
    SUM(o.quantity) AS total_units_sold,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Query 2: High-spending customers (Total spend > 10000)
-- Find customers who spent more than 10000 in total.
SELECT 
    c.customer_name,
    c.city,
    SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name, c.city
HAVING SUM(o.quantity * p.price) > 10000
ORDER BY total_spent DESC;

-- Query 3: Repeat buyers
-- Find customers who placed more than one order.
SELECT 
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_items_purchased
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- Query 4: City-wise revenue
-- Compare total orders and revenue across cities.
SELECT 
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    SUM(o.quantity * p.price) AS city_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_revenue DESC;

-- Query 5: Products with no orders
-- Find listed products that have not been ordered yet.
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;
