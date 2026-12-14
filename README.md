# Data-Analysis-Project-3
SQL
About the Project

In this task, I used SQLite to create a simple Ecommerce database and ran basic SQL queries to analyze customers, products, and orders.

Tool Used

SQLite (SQL queries are standard and also work in MySQL and PostgreSQL)

Database Tables

customers (8 customers)

products (8 products across Electronics, Clothing, and Home)

orders (12 customer orders)

Queries Included in task3_ecommerce_queries.sql

SELECT, WHERE, ORDER BY – Filtered Electronics products priced above 1000 and sorted by price.

GROUP BY with SUM & AVG – Calculated total orders, total sales, and average order value per category.

INNER JOIN – Combined orders with customer names and product names.

LEFT JOIN – Listed all customers and their total spending, including a customer with no orders (Neha Gupta).

RIGHT JOIN – Listed all products and matching orders, including an unsold product (Smart Watch).

Subquery – Found orders with amounts higher than the average order value.

View – Created customer_sales_summary view to reuse customer order totals easily.

Indexes – Added indexes on orders(customer_id) and orders(product_id) and verified usage with EXPLAIN QUERY PLAN.

Output Screenshots

Files in This Repository

task3_ecommerce_queries.sql – Complete SQL script (table setup, sample data, and all 8 queries)

task3_outputs_part1.png – Output screenshot for Queries 1–4

task3_outputs_part2.png – Output screenshot for Queries 5–8

README.md – Project summary
