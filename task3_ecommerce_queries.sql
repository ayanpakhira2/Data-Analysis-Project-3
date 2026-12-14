
-- Task 3: SQL for Data Analysis
-- Dataset: Simple Ecommerce SQL Database
-- Tool: SQLite (compatible with MySQL / PostgreSQL)


-- 1. Create Tables
DROP VIEW IF EXISTS customer_sales_summary;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Insert Sample Data
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Mumbai', '2024-01-10'),
(2, 'Priya Das', 'Kolkata', '2024-02-15'),
(3, 'Amit Verma', 'Delhi', '2024-03-05'),
(4, 'Sneha Roy', 'Bangalore', '2024-03-20'),
(5, 'Rohan Patel', 'Pune', '2024-04-12'),
(6, 'Ananya Sen', 'Kolkata', '2024-05-01'),
(7, 'Vikram Singh', 'Delhi', '2024-06-18'),
(8, 'Neha Gupta', 'Mumbai', '2024-07-22');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 800),
(102, 'Bluetooth Headphones', 'Electronics', 2500),
(103, 'Mechanical Keyboard', 'Electronics', 3200),
(104, 'Cotton T-Shirt', 'Clothing', 600),
(105, 'Denim Jacket', 'Clothing', 2200),
(106, 'Coffee Maker', 'Home', 3500),
(107, 'Water Bottle', 'Home', 500),
(108, 'Smart Watch', 'Electronics', 4500);

INSERT INTO orders VALUES
(1001, 1, 102, 1, '2024-08-01', 2500),
(1002, 2, 104, 2, '2024-08-03', 1200),
(1003, 1, 101, 1, '2024-08-05', 800),
(1004, 3, 106, 1, '2024-08-10', 3500),
(1005, 4, 103, 1, '2024-08-12', 3200),
(1006, 2, 105, 1, '2024-08-15', 2200),
(1007, 5, 107, 3, '2024-08-18', 1500),
(1008, 3, 102, 2, '2024-08-20', 5000),
(1009, 6, 104, 1, '2024-08-22', 600),
(1010, 4, 106, 1, '2024-08-25', 3500),
(1011, 7, 101, 2, '2024-08-28', 1600),
(1012, 1, 105, 1, '2024-09-02', 2200);

-- 3. Analysis Queries

-- Query 1: Find Electronics products priced above 1000 (highest to lowest)
SELECT product_name, category, price
FROM products
WHERE category = 'Electronics' AND price > 1000
ORDER BY price DESC;

-- Query 2: Total sales, average order value, and order count by category
SELECT p.category,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_sales,
       ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Query 3: Show order details with customer name and product name
SELECT o.order_id, c.name AS customer_name, p.product_name, o.quantity, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_id;

-- Query 4: Show all customers and their total spending (including 0 orders)
SELECT c.customer_id, c.name, c.city, SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC;

-- Query 5: Show all products and matching orders (including unsold products)
SELECT o.order_id, p.product_name, p.category, o.quantity, o.total_amount
FROM orders o
RIGHT JOIN products p ON o.product_id = p.product_id
ORDER BY p.product_id, o.order_id;

-- Query 6: Find orders with amount greater than the average order amount
SELECT c.name AS customer_name, o.order_id, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > (
    SELECT AVG(total_amount) FROM orders
)
ORDER BY o.total_amount DESC;

-- Query 7: Create a view for customer sales summary
CREATE VIEW customer_sales_summary AS
SELECT c.customer_id,
       c.name,
       c.city,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.city;

SELECT * FROM customer_sales_summary
ORDER BY total_spent DESC;

-- Query 8: Create indexes on foreign key columns and check query plan
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_product ON orders(product_id);

EXPLAIN QUERY PLAN
SELECT * FROM orders WHERE customer_id = 1;