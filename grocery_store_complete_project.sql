-- ============================================================
--   GROCERY STORE MANAGEMENT — COMPLETE SQL PROJECT
--   Interview-Ready | Schema + Data + All Analysis Queries
-- ============================================================


-- ==========================
-- SECTION 1: DATABASE SETUP
-- ==========================

CREATE DATABASE IF NOT EXISTS grocery_store;
USE grocery_store;


-- ==========================
-- SECTION 2: TABLE CREATION
-- ==========================

DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier;

CREATE TABLE supplier (
    sup_id   TINYINT AUTO_INCREMENT PRIMARY KEY,
    sup_name VARCHAR(255),
    address  TEXT
);

CREATE TABLE categories (
    cat_id   TINYINT AUTO_INCREMENT PRIMARY KEY,
    cat_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id    TINYINT AUTO_INCREMENT PRIMARY KEY,
    emp_name  VARCHAR(255),
    hire_date VARCHAR(255)
);

CREATE TABLE customers (
    cust_id   SMALLINT AUTO_INCREMENT PRIMARY KEY,
    cust_name VARCHAR(255),
    address   TEXT
);

CREATE TABLE products (
    prod_id   TINYINT AUTO_INCREMENT PRIMARY KEY,
    prod_name VARCHAR(255),
    sup_id    TINYINT,
    cat_id    TINYINT,
    price     DECIMAL(10,2),
    FOREIGN KEY (sup_id) REFERENCES supplier(sup_id)  ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (cat_id) REFERENCES categories(cat_id) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE orders (
    ord_id     SMALLINT AUTO_INCREMENT PRIMARY KEY,
    cust_id    SMALLINT,
    emp_id     TINYINT,
    order_date VARCHAR(255),
    FOREIGN KEY (cust_id) REFERENCES customers(cust_id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (emp_id)  REFERENCES employees(emp_id)  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE order_details (
    ord_detID   SMALLINT AUTO_INCREMENT PRIMARY KEY,
    ord_id      SMALLINT,
    prod_id     TINYINT,
    quantity    TINYINT,
    each_price  DECIMAL(10,2),
    total_price DECIMAL(10,2),
    FOREIGN KEY (ord_id)  REFERENCES orders(ord_id)    ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (prod_id) REFERENCES products(prod_id) ON UPDATE CASCADE ON DELETE CASCADE
);


-- ========================
-- SECTION 3: SAMPLE DATA
-- ========================

-- Suppliers (6 records)
INSERT INTO supplier (sup_name, address) VALUES
('FreshFarm Co.',      '12 Harvest Lane, Pune'),
('DairyBest Ltd.',     '34 Milk Road, Ahmedabad'),
('SnackWorld Inc.',    '78 Crunch Street, Mumbai'),
('GreenLeaf Organics', '56 Eco Park, Bangalore'),
('OceanCatch Exports', '22 Harbor Drive, Chennai'),
('GrainMaster Corp.',  '90 Wheat Ave, Nagpur');

-- Categories (6 records)
INSERT INTO categories (cat_name) VALUES
('Fruits & Vegetables'),
('Dairy & Eggs'),
('Snacks & Beverages'),
('Meat & Seafood'),
('Bakery & Grains'),
('Organic & Health');

-- Employees (5 records)
INSERT INTO employees (emp_name, hire_date) VALUES
('Amit Sharma',   '2021-03-15'),
('Priya Nair',    '2020-07-01'),
('Ravi Patel',    '2022-01-10'),
('Sunita Mehra',  '2019-11-20'),
('Karan Joshi',   '2023-05-05');

-- Customers (10 records)
INSERT INTO customers (cust_name, address) VALUES
('Neha Verma',      '5 Rose Lane, Delhi'),
('Arjun Kapoor',    '17 Oak Street, Mumbai'),
('Divya Singh',     '8 Green Park, Bangalore'),
('Rohit Malhotra',  '23 Nehru Nagar, Pune'),
('Pooja Iyer',      '11 Palm Avenue, Chennai'),
('Suresh Kumar',    '9 Shanti Nagar, Hyderabad'),
('Anjali Das',      '14 Blue Bell Road, Kolkata'),
('Vikram Nair',     '3 MG Road, Kochi'),
('Meena Pillai',    '7 Sunrise Colony, Coimbatore'),
('Rajesh Tiwari',   '19 Civil Lines, Lucknow');

-- Products (15 records)
INSERT INTO products (prod_name, sup_id, cat_id, price) VALUES
('Tomatoes (1 kg)',       1, 1, 35.00),
('Spinach (500 g)',       1, 1, 20.00),
('Full Cream Milk (1 L)', 2, 2, 58.00),
('Paneer (200 g)',        2, 2, 85.00),
('Butter (500 g)',        2, 2, 120.00),
('Lays Chips (Pack)',     3, 3, 30.00),
('Orange Juice (1 L)',    3, 3, 75.00),
('Cola (2 L)',            3, 3, 45.00),
('Chicken Breast (500g)', 5, 4, 180.00),
('Salmon Fillet (300g)',  5, 4, 320.00),
('Whole Wheat Bread',     6, 5, 55.00),
('Basmati Rice (1 kg)',   6, 5, 95.00),
('Organic Honey (250 g)', 4, 6, 210.00),
('Chia Seeds (200 g)',    4, 6, 160.00),
('Almond Milk (1 L)',     4, 6, 140.00);

-- Orders (20 records)
INSERT INTO orders (cust_id, emp_id, order_date) VALUES
(1,  2, '2024-01-05'),
(2,  1, '2024-01-07'),
(3,  3, '2024-01-10'),
(4,  2, '2024-01-12'),
(5,  4, '2024-02-01'),
(6,  1, '2024-02-03'),
(7,  5, '2024-02-14'),
(8,  3, '2024-02-20'),
(9,  4, '2024-03-02'),
(10, 2, '2024-03-05'),
(1,  1, '2024-03-10'),
(2,  3, '2024-03-15'),
(3,  5, '2024-03-20'),
(4,  4, '2024-04-01'),
(5,  2, '2024-04-05'),
(6,  1, '2024-04-10'),
(7,  3, '2024-04-18'),
(8,  5, '2024-05-02'),
(1,  4, '2024-05-15'),
(2,  2, '2024-05-20');

-- Order Details (40 records — 2 line items per order on average)
INSERT INTO order_details (ord_id, prod_id, quantity, each_price, total_price) VALUES
(1,  1,  3, 35.00,  105.00),
(1,  3,  2, 58.00,  116.00),
(2,  6,  5, 30.00,  150.00),
(2,  8,  2, 45.00,   90.00),
(3,  9,  2,180.00,  360.00),
(3,  11, 1, 55.00,   55.00),
(4,  4,  2, 85.00,  170.00),
(4,  13, 1,210.00,  210.00),
(5,  7,  3, 75.00,  225.00),
(5,  15, 2,140.00,  280.00),
(6,  12, 4, 95.00,  380.00),
(6,  2,  3, 20.00,   60.00),
(7,  10, 1,320.00,  320.00),
(7,  5,  2,120.00,  240.00),
(8,  14, 3,160.00,  480.00),
(8,  6,  4, 30.00,  120.00),
(9,  3,  5, 58.00,  290.00),
(9,  4,  1, 85.00,   85.00),
(10, 11, 2, 55.00,  110.00),
(10, 1,  4, 35.00,  140.00),
(11, 9,  3,180.00,  540.00),
(11, 7,  2, 75.00,  150.00),
(12, 13, 2,210.00,  420.00),
(12, 8,  3, 45.00,  135.00),
(13, 12, 5, 95.00,  475.00),
(13, 2,  4, 20.00,   80.00),
(14, 15, 3,140.00,  420.00),
(14, 6,  5, 30.00,  150.00),
(15, 10, 2,320.00,  640.00),
(15, 3,  4, 58.00,  232.00),
(16, 5,  3,120.00,  360.00),
(16, 14, 2,160.00,  320.00),
(17, 1,  6, 35.00,  210.00),
(17, 11, 3, 55.00,  165.00),
(18, 4,  2, 85.00,  170.00),
(18, 13, 1,210.00,  210.00),
(19, 9,  4,180.00,  720.00),
(19, 7,  3, 75.00,  225.00),
(20, 12, 3, 95.00,  285.00),
(20, 15, 2,140.00,  280.00);


-- ==================================
-- SECTION 4: ANALYSIS QUERIES
-- ==================================

-- ─────────────────────────────────
-- 4.1  CUSTOMER INSIGHTS
-- ─────────────────────────────────

-- Q1: How many unique customers have placed orders?
SELECT COUNT(DISTINCT cust_id) AS unique_customers
FROM orders;
-- RESULT: 10 unique customers. Shows customer reach.

-- Q2: Which customers have placed the highest number of orders?
SELECT c.cust_name,
       COUNT(o.ord_id) AS total_orders
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.cust_name
ORDER BY total_orders DESC;
-- Neha Verma placed 3 orders — highest engagement.

-- Q3: Total and average purchase value per customer
SELECT c.cust_name,
       ROUND(SUM(od.total_price), 2) AS total_purchase,
       ROUND(AVG(od.total_price), 2) AS avg_per_line_item
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY c.cust_id, c.cust_name
ORDER BY total_purchase DESC;

-- Q4: Top 5 customers by total purchase amount
SELECT c.cust_name,
       ROUND(SUM(od.total_price), 2) AS total_spent
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY c.cust_id, c.cust_name
ORDER BY total_spent DESC
LIMIT 5;


-- ─────────────────────────────────
-- 4.2  PRODUCT PERFORMANCE
-- ─────────────────────────────────

-- Q5: Number of products in each category
SELECT ca.cat_name,
       COUNT(p.prod_id) AS product_count
FROM categories ca
LEFT JOIN products p ON ca.cat_id = p.cat_id
GROUP BY ca.cat_id, ca.cat_name
ORDER BY product_count DESC;

-- Q6: Average price of products by category
SELECT ca.cat_name,
       ROUND(AVG(p.price), 2) AS avg_price
FROM categories ca
JOIN products p ON ca.cat_id = p.cat_id
GROUP BY ca.cat_id, ca.cat_name
ORDER BY avg_price DESC;

-- Q7: Products with the highest total sales volume (by quantity)
SELECT p.prod_name,
       SUM(od.quantity) AS total_qty_sold
FROM products p
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_id, p.prod_name
ORDER BY total_qty_sold DESC
LIMIT 10;

-- Q8: Total revenue generated by each product
SELECT p.prod_name,
       ROUND(SUM(od.total_price), 2) AS total_revenue
FROM products p
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_id, p.prod_name
ORDER BY total_revenue DESC;

-- Q9: Product sales by category AND supplier (cross-dimensional)
SELECT ca.cat_name,
       s.sup_name,
       ROUND(SUM(od.total_price), 2) AS revenue
FROM order_details od
JOIN products p ON od.prod_id = p.prod_id
JOIN categories ca ON p.cat_id = ca.cat_id
JOIN supplier s ON p.sup_id = s.sup_id
GROUP BY ca.cat_id, ca.cat_name, s.sup_id, s.sup_name
ORDER BY revenue DESC;


-- ─────────────────────────────────
-- 4.3  SALES AND ORDER TRENDS
-- ─────────────────────────────────

-- Q10: Total number of orders placed
SELECT COUNT(*) AS total_orders FROM orders;

-- Q11: Average order value
SELECT ROUND(AVG(order_total), 2) AS avg_order_value
FROM (
    SELECT ord_id, SUM(total_price) AS order_total
    FROM order_details
    GROUP BY ord_id
) AS order_summary;

-- Q12: Dates with most orders placed
SELECT order_date,
       COUNT(*) AS orders_on_day
FROM orders
GROUP BY order_date
ORDER BY orders_on_day DESC
LIMIT 5;

-- Q13: Monthly trends — order volume and revenue
SELECT DATE_FORMAT(STR_TO_DATE(o.order_date, '%Y-%m-%d'), '%Y-%m') AS month,
       COUNT(DISTINCT o.ord_id)              AS total_orders,
       ROUND(SUM(od.total_price), 2)         AS monthly_revenue
FROM orders o
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY month
ORDER BY month;
-- NOTE: order_date is VARCHAR; STR_TO_DATE converts it for grouping.

-- Q14: Order patterns on weekdays vs weekends
SELECT
    CASE
        WHEN DAYOFWEEK(STR_TO_DATE(order_date, '%Y-%m-%d')) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS total_orders,
    ROUND(SUM(od.total_price), 2) AS total_revenue
FROM orders o
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY day_type;


-- ─────────────────────────────────
-- 4.4  SUPPLIER CONTRIBUTION
-- ─────────────────────────────────

-- Q15: How many suppliers exist?
SELECT COUNT(*) AS total_suppliers FROM supplier;

-- Q16: Supplier providing the most products
SELECT s.sup_name,
       COUNT(p.prod_id) AS num_products
FROM supplier s
JOIN products p ON s.sup_id = p.sup_id
GROUP BY s.sup_id, s.sup_name
ORDER BY num_products DESC
LIMIT 1;

-- Q17: Average price of products from each supplier
SELECT s.sup_name,
       ROUND(AVG(p.price), 2) AS avg_product_price
FROM supplier s
JOIN products p ON s.sup_id = p.sup_id
GROUP BY s.sup_id, s.sup_name
ORDER BY avg_product_price DESC;

-- Q18: Supplier contribution to total product revenue
SELECT s.sup_name,
       ROUND(SUM(od.total_price), 2) AS total_revenue
FROM supplier s
JOIN products p ON s.sup_id = p.sup_id
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY s.sup_id, s.sup_name
ORDER BY total_revenue DESC;


-- ─────────────────────────────────
-- 4.5  EMPLOYEE PERFORMANCE
-- ─────────────────────────────────

-- Q19: How many employees have processed orders?
SELECT COUNT(DISTINCT emp_id) AS active_employees FROM orders;

-- Q20: Employees who handled the most orders
SELECT e.emp_name,
       COUNT(o.ord_id) AS orders_handled
FROM employees e
JOIN orders o ON e.emp_id = o.emp_id
GROUP BY e.emp_id, e.emp_name
ORDER BY orders_handled DESC;

-- Q21: Total sales value processed by each employee
SELECT e.emp_name,
       ROUND(SUM(od.total_price), 2) AS total_sales_handled
FROM employees e
JOIN orders o ON e.emp_id = o.emp_id
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY e.emp_id, e.emp_name
ORDER BY total_sales_handled DESC;

-- Q22: Average order value handled per employee
SELECT e.emp_name,
       ROUND(AVG(order_total), 2) AS avg_order_value
FROM employees e
JOIN orders o ON e.emp_id = o.emp_id
JOIN (
    SELECT ord_id, SUM(total_price) AS order_total
    FROM order_details
    GROUP BY ord_id
) AS order_totals ON o.ord_id = order_totals.ord_id
GROUP BY e.emp_id, e.emp_name
ORDER BY avg_order_value DESC;


-- ─────────────────────────────────
-- 4.6  ORDER DETAILS DEEP DIVE
-- ─────────────────────────────────

-- Q23: Relationship between quantity and total price (correlation check)
SELECT od.quantity,
       ROUND(AVG(od.total_price), 2) AS avg_total_price
FROM order_details od
GROUP BY od.quantity
ORDER BY od.quantity;

-- Q24: Average quantity ordered per product
SELECT p.prod_name,
       ROUND(AVG(od.quantity), 2) AS avg_qty_per_order
FROM products p
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_id, p.prod_name
ORDER BY avg_qty_per_order DESC;

-- Q25: How unit price (each_price) varies across products and orders
SELECT p.prod_name,
       MIN(od.each_price) AS min_price,
       MAX(od.each_price) AS max_price,
       ROUND(AVG(od.each_price), 2) AS avg_price,
       COUNT(od.ord_detID) AS times_ordered
FROM products p
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_id, p.prod_name
ORDER BY times_ordered DESC;


-- ==================================
-- SECTION 5: BONUS / ADVANCED QUERIES
-- ==================================

-- B1: Products never ordered (LEFT JOIN trick)
SELECT p.prod_name
FROM products p
LEFT JOIN order_details od ON p.prod_id = od.prod_id
WHERE od.prod_id IS NULL;

-- B2: Customer who spent the most in a single order
SELECT c.cust_name,
       o.ord_id,
       o.order_date,
       ROUND(SUM(od.total_price), 2) AS order_value
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY c.cust_name, o.ord_id, o.order_date
ORDER BY order_value DESC
LIMIT 1;

-- B3: Running total revenue by month (window function)
SELECT month,
       monthly_revenue,
       ROUND(SUM(monthly_revenue) OVER (ORDER BY month), 2) AS running_total
FROM (
    SELECT DATE_FORMAT(STR_TO_DATE(o.order_date, '%Y-%m-%d'), '%Y-%m') AS month,
           SUM(od.total_price) AS monthly_revenue
    FROM orders o
    JOIN order_details od ON o.ord_id = od.ord_id
    GROUP BY month
) AS monthly
ORDER BY month;

-- B4: Rank employees by total sales (window function)
SELECT emp_name,
       total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM (
    SELECT e.emp_name,
           ROUND(SUM(od.total_price), 2) AS total_sales
    FROM employees e
    JOIN orders o ON e.emp_id = o.emp_id
    JOIN order_details od ON o.ord_id = od.ord_id
    GROUP BY e.emp_id, e.emp_name
) AS emp_sales;

-- B5: Top product per category (subquery + GROUP BY)
SELECT ca.cat_name,
       p.prod_name,
       ROUND(SUM(od.total_price), 2) AS revenue
FROM categories ca
JOIN products p ON ca.cat_id = p.cat_id
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY ca.cat_id, ca.cat_name, p.prod_id, p.prod_name
HAVING revenue = (
    SELECT MAX(inner_rev)
    FROM (
        SELECT p2.cat_id,
               SUM(od2.total_price) AS inner_rev
        FROM products p2
        JOIN order_details od2 ON p2.prod_id = od2.prod_id
        GROUP BY p2.cat_id, p2.prod_id
    ) AS sub
    WHERE sub.cat_id = ca.cat_id
)
ORDER BY revenue DESC;

