-- BUSINESS DATA ANALYSIS USING SQL
-- Internship Project: Codomax Digital Solutions

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS business_analysis;

USE business_analysis;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sales;


-- STEP 2: CREATE SALES TABLE

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    customer_name VARCHAR(100),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    region VARCHAR(50)
);


-- STEP 3: INSERT SALES DATA

INSERT INTO sales VALUES
(1, '2026-01-01', 'Arun', 'Laptop', 'Electronics', 2, 45000, 'Chennai'),
(2, '2026-01-02', 'Priya', 'Phone', 'Electronics', 3, 20000, 'Bangalore'),
(3, '2026-01-03', 'Rahul', 'Chair', 'Furniture', 5, 3000, 'Chennai'),
(4, '2026-01-04', 'Divya', 'Table', 'Furniture', 2, 7000, 'Hyderabad'),
(5, '2026-01-05', 'Karthik', 'Laptop', 'Electronics', 1, 45000, 'Mumbai'),
(6, '2026-01-06', 'Sneha', 'Phone', 'Electronics', 2, 20000, 'Chennai'),
(7, '2026-01-07', 'Vijay', 'Sofa', 'Furniture', 1, 25000, 'Bangalore'),
(8, '2026-01-08', 'Meena', 'Laptop', 'Electronics', 1, 45000, 'Hyderabad'),
(9, '2026-01-09', 'Ajay', 'Chair', 'Furniture', 4, 3000, 'Mumbai'),
(10, '2026-01-10', 'Nisha', 'Phone', 'Electronics', 2, 20000, 'Chennai');

-- STEP 4: CREATE CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_type VARCHAR(50)
);


-- STEP 5: INSERT CUSTOMER DATA

INSERT INTO customers VALUES
(1, 'Arun', 'Regular'),
(2, 'Priya', 'Premium'),
(3, 'Rahul', 'Regular'),
(4, 'Divya', 'Premium'),
(5, 'Karthik', 'Regular'),
(6, 'Sneha', 'Premium'),
(7, 'Vijay', 'Regular'),
(8, 'Meena', 'Premium'),
(9, 'Ajay', 'Regular'),
(10, 'Nisha', 'Premium');

-- STEP 6: BASIC DATA ANALYSIS

-- 1. Display all sales records
SELECT * FROM sales;

-- 2. Calculate total revenue
SELECT SUM(quantity * unit_price) AS total_revenue
FROM sales;

-- 3. Count total sales
SELECT COUNT(*) AS total_sales
FROM sales;

-- 4. Calculate average revenue
SELECT AVG(quantity * unit_price) AS average_revenue
FROM sales;

-- 5. Find highest and lowest sale values
SELECT
    MAX(quantity * unit_price) AS highest_revenue,
    MIN(quantity * unit_price) AS lowest_revenue
FROM sales;

-- 6. Revenue by category
SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY category;

-- 7. Revenue by region
SELECT
    region,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- STEP 7: FILTERING AND SORTING

-- 1. Display Chennai sales
SELECT *
FROM sales
WHERE region = 'Chennai';

-- 2. Chennai Electronics sales
SELECT *
FROM sales
WHERE region = 'Chennai'
AND category = 'Electronics';

-- 3. Sales from Chennai or Bangalore
SELECT *
FROM sales
WHERE region = 'Chennai'
OR region = 'Bangalore';

-- 4. Categories with revenue above 100000
SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY category
HAVING SUM(quantity * unit_price) > 100000;

-- 5. Display products by highest revenue
SELECT
    product,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;

-- STEP 8: SQL JOIN OPERATIONS

-- 1. INNER JOIN
SELECT
    sales.sale_id,
    sales.customer_name,
    sales.product,
    sales.quantity,
    customers.customer_type
FROM sales
INNER JOIN customers
ON sales.customer_name = customers.customer_name;


-- 2. LEFT JOIN
SELECT
    sales.customer_name,
    sales.product,
    customers.customer_type
FROM sales
LEFT JOIN customers
ON sales.customer_name = customers.customer_name;


-- 3. RIGHT JOIN
SELECT
    sales.customer_name,
    sales.product,
    customers.customer_type
FROM sales
RIGHT JOIN customers
ON sales.customer_name = customers.customer_name;


-- 4. Revenue by customer type
SELECT
    customers.customer_type,
    SUM(sales.quantity * sales.unit_price) AS total_revenue
FROM sales
INNER JOIN customers
ON sales.customer_name = customers.customer_name
GROUP BY customers.customer_type;


-- 5. Electronics purchases with customer details
SELECT
    customers.customer_name,
    customers.customer_type,
    sales.product,
    sales.unit_price
FROM customers
INNER JOIN sales
ON customers.customer_name = sales.customer_name
WHERE sales.category = 'Electronics';

-- STEP 9: ADVANCED BUSINESS ANALYSIS

-- 1. Top 3 products by revenue
SELECT
    product,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 3;


-- 2. Sales above average sale value
SELECT
    sale_id,
    customer_name,
    product,
    (quantity * unit_price) AS revenue
FROM sales
WHERE (quantity * unit_price) >
    (SELECT AVG(quantity * unit_price) FROM sales);


-- 3. Customer with highest revenue
SELECT
    customer_name,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 1;


-- 4. Number of sales by region
SELECT
    region,
    COUNT(*) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;


-- 5. Average revenue by region
SELECT
    region,
    AVG(quantity * unit_price) AS average_revenue
FROM sales
GROUP BY region
ORDER BY average_revenue DESC;


-- 6. Products with total quantity greater than 2
SELECT
    product,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY product
HAVING SUM(quantity) > 2
ORDER BY total_quantity DESC;

-- STEP 10: CATEGORY AND BUSINESS INSIGHTS

-- 1. Average revenue by category
SELECT
    category,
    AVG(quantity * unit_price) AS average_revenue
FROM sales
GROUP BY category
HAVING AVG(quantity * unit_price) > 30000;


-- 2. Highest-selling category by quantity
SELECT
    category,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY category
ORDER BY total_quantity DESC
LIMIT 1;


-- 3. Product quantity by category
SELECT
    category,
    product,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY category, product
ORDER BY category, total_quantity DESC;


-- 4. Revenue percentage by category
SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue,
    ROUND(
        SUM(quantity * unit_price) * 100 /
        (SELECT SUM(quantity * unit_price) FROM sales),
        2
    ) AS revenue_percentage
FROM sales
GROUP BY category
ORDER BY revenue_percentage DESC;


-- 5. Overall business summary
SELECT
    COUNT(*) AS total_sales,
    SUM(quantity * unit_price) AS total_revenue,
    ROUND(AVG(quantity * unit_price), 2) AS average_sale_value,
    MAX(quantity * unit_price) AS highest_sale_value,
    MIN(quantity * unit_price) AS lowest_sale_value
FROM sales;
