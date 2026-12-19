-- WEEK 2 INTERNSHIP ASSIGNMENT
-- SQL FOR DATA ANALYSIS
-- Dataset: 200 Sales Records
-- Database: sales_analysis

USE sales_analysis;


-- 1. VIEW ALL RECORDS

SELECT *
FROM sql_sales_dataset_200_rows;


-- 2. FILTER ORDERS ABOVE 10000

SELECT *
FROM sql_sales_dataset_200_rows
WHERE total_price > 10000;


-- 3. SORT ORDERS BY PRICE

SELECT *
FROM sql_sales_dataset_200_rows
ORDER BY total_price DESC;


-- 4. CALCULATE TOTAL REVENUE

SELECT SUM(total_price) AS total_revenue
FROM sql_sales_dataset_200_rows;


-- 5. CALCULATE AVERAGE ORDER VALUE

SELECT AVG(total_price) AS average_order_value
FROM sql_sales_dataset_200_rows;


-- 6. COUNT TOTAL ORDERS

SELECT COUNT(*) AS total_orders
FROM sql_sales_dataset_200_rows;


-- 7. CATEGORY-WISE REVENUE

SELECT
    category,
    SUM(total_price) AS category_revenue
FROM sql_sales_dataset_200_rows
GROUP BY category
ORDER BY category_revenue DESC;


-- 8. REGION-WISE REVENUE

SELECT
    region,
    SUM(total_price) AS region_revenue
FROM sql_sales_dataset_200_rows
GROUP BY region
ORDER BY region_revenue DESC;


-- 9. TOP 10 CUSTOMERS BY ORDER VALUE

SELECT
    customer_name,
    total_price
FROM sql_sales_dataset_200_rows
ORDER BY total_price DESC
LIMIT 10;


-- 10. SUBQUERY: ORDERS ABOVE AVERAGE VALUE

SELECT
    order_id,
    customer_name,
    total_price
FROM sql_sales_dataset_200_rows
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sql_sales_dataset_200_rows
);


-- 11. CASE STATEMENT: ORDER CLASSIFICATION

SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 20000 THEN 'High Value'
        WHEN total_price >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM sql_sales_dataset_200_rows;


-- 12. CREATE CATEGORY TARGETS TABLE

CREATE TABLE category_targets (
    category VARCHAR(50),
    sales_target DECIMAL(12,2)
);


-- 13. INSERT SALES TARGETS

INSERT INTO category_targets (category, sales_target)
VALUES
('Furniture', 700000),
('Grocery', 650000),
('Electronics', 600000),
('Clothing', 500000);


-- 14. JOIN: ACTUAL REVENUE VS SALES TARGET

SELECT
    s.category,
    SUM(s.total_price) AS actual_revenue,
    t.sales_target
FROM sql_sales_dataset_200_rows AS s
INNER JOIN category_targets AS t
ON s.category = t.category
GROUP BY s.category, t.sales_target
ORDER BY actual_revenue DESC;


-- 15. VIEW CATEGORY TARGETS

SELECT *
FROM category_targets;
