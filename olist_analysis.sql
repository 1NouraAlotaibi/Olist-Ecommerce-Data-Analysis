-- =========================================
-- OLIST E-COMMERCE SQL ANALYSIS
-- =========================================
-- 01. Order Status Analysis
-- Count orders by their current status
select 
order_status, 
count(*) AS total_orders
from orders
group by order_status
order by total_orders desc;

 -- 02. Total Numbers of orders
 -- Calculate the total number of orders
SELECT count(*) as total_orders
FROM orders;

-- 03. Delivery Rate
-- Calculate the percentage of orders that were delivered
SELECT 
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE order_status = 'delivered') AS delivered_orders,
    ROUND(
        COUNT(*) FILTER (WHERE order_status = 'delivered') * 100.0 / COUNT(*),
        2
    ) AS delivery_rate
FROM orders;

-- 04. Monthly Order Trend
-- Analyze the number of orders per month

SELECT 
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

-- 05. Overall Sales Performance
-- Calculate total items sold, total sales, and average item price

SELECT 
     count(*) As total_items,
	 round(sum(price),2) as total_sales,
	 round(avg(price),2) as average_item_price
FROM order_items;

-- 06. Sales by Order Status
-- Calculate total sales for each order status

SELECT
     o.order_status,
	 round(SUM(oi.price), 2) AS total_sales
FROM orders AS o
JOIN order_items AS oi
     ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_sales DESC;

-- 07. Average Order Value

SELECT 
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT 
        o.order_id,
        SUM(oi.price + oi.freight_value) AS order_total
    FROM orders AS o
    JOIN order_items AS oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
) AS order_totals;

-- 08. Top 10 Product Categories by Sales
-- Identify the highest-selling product categorie

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items AS oi
JOIN products AS p
     ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_sales DESC
LIMIT 10;

-- 09. Top 10 Products by Units Sold
-- Identify the most frequently purchased products

SELECT
    oi.product_id,
    COUNT(*) AS units_sold,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items AS oi
GROUP BY oi.product_id
ORDER BY units_sold DESC
LIMIT 10;

-- 10. Review Score Distribution
-- Count the number of reviews for each score

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- 11. Average Customer Review Score
-- Calculate the overall average review score

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM order_reviews;

-- 12. Average Delivery Time
-- Calculate the average number of days from purchase to delivery

SELECT
    ROUND(
        AVG(DATE(order_delivered_customer_date) - DATE(order_purchase_timestamp)),
        2
    ) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


-- 13. Late Orders
-- Count delivered orders that arrived after the estimated delivery date

SELECT
    COUNT(*) AS late_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date > order_estimated_delivery_date;

-- 14. Late Delivery Rate
-- Calculate the percentage of delivered orders that arrived late

SELECT
    ROUND(
        COUNT(*) FILTER (
            WHERE order_delivered_customer_date > order_estimated_delivery_date
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_rate
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- 15. Top 10 Customers by Number of Orders
-- Identify customers with the highest number of orders

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;

-- 16. Repeat Customer Rate
-- Calculate the percentage of customers who placed more than one order

SELECT
    COUNT(*) FILTER (WHERE total_orders > 1) AS repeat_customers,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) FILTER (WHERE total_orders > 1) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_rate
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_orders;

-- 17. Monthly Revenue
-- Calculate monthly revenue from delivered orders
-- including product price and freight cost

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS monthly_sales
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;

-- 18. Review Score vs Sales
-- Compare sales across different review scores

SELECT
    r.review_score,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_reviews AS r
JOIN orders AS o
    ON r.order_id = o.order_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY r.review_score
ORDER BY r.review_score DESC;

-- 19. Average Delivery Time by State
-- Compare average delivery days across customer states

SELECT
    c.customer_state,
    ROUND(
        AVG(DATE(o.order_delivered_customer_date) - DATE(o.order_purchase_timestamp)),
        2
    ) AS average_delivery_days
FROM orders AS o
JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC;

-- 20. Top 10 Product Categories by Revenue
-- Identify the product categories generating the highest revenue

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue
FROM order_items AS oi
JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;

-- 21. Average Order Value by State
-- Compare average delivered order value across customer states

SELECT
    c.customer_state,
    ROUND(
        SUM(oi.price + oi.freight_value)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY average_order_value DESC;


-- 22. Data Quality Check
-- Check for missing values in important order fields

SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE order_status IS NULL) AS missing_order_status,
    COUNT(*) FILTER (WHERE order_purchase_timestamp IS NULL) AS missing_purchase_date
FROM orders;

-- 23. Top Product Categories Using CTE and Window Function
-- Rank product categories based on total sales

WITH category_sales AS (
    SELECT
        p.product_category_name,
        ROUND(SUM(oi.price), 2) AS total_sales
    FROM order_items AS oi
    JOIN products AS p
        ON oi.product_id = p.product_id
    GROUP BY p.product_category_name
),
ranked_categories AS (
    SELECT
        product_category_name,
        total_sales,
        RANK() OVER (
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM category_sales
)
SELECT
    product_category_name,
    total_sales,
    sales_rank
FROM ranked_categories
WHERE sales_rank <= 10
ORDER BY sales_rank;