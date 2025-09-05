-- =====================================================
-- ANALYSIS QUERIES FOR SUPERSTORE DATASET
-- Using cleaned table: superstore_clean
-- =====================================================

USE retail_orders;

-- 1. Total number of orders
SELECT COUNT(DISTINCT Order_ID) AS total_orders
FROM superstore_clean;

-- 2. Top 10 customers by sales
SELECT Customer_Name, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Sales by Region
SELECT Region, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY Region
ORDER BY total_sales DESC;

-- 4. Profit by Category
SELECT Category, SUM(Profit) AS total_profit
FROM superstore_clean
GROUP BY Category
ORDER BY total_profit DESC;

-- 5. Sales by Sub-Category (Top 10)
SELECT Sub_Category, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY Sub_Category
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Yearly Sales Trend
SELECT YEAR(Order_Date) AS order_year, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY YEAR(Order_Date)
ORDER BY order_year;

-- 7. Monthly Sales Trend
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS order_month, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY order_month
ORDER BY order_month;

-- 8. Average Order Value (AOV)
SELECT ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value
FROM superstore_clean;

-- 9. Top 5 Products by Profit
SELECT Product_Name, SUM(Profit) AS total_profit
FROM superstore_clean
GROUP BY Product_Name
ORDER BY total_profit DESC
LIMIT 5;

-- 10. Loss-making Products (negative profit)
SELECT Product_Name, SUM(Profit) AS total_profit
FROM superstore_clean
GROUP BY Product_Name
HAVING total_profit < 0
ORDER BY total_profit ASC
LIMIT 10;

-- 11. Sales Contribution by Segment
SELECT Segment, SUM(Sales) AS total_sales, 
       ROUND(100 * SUM(Sales) / (SELECT SUM(Sales) FROM superstore_clean), 2) AS pct_contribution
FROM superstore_clean
GROUP BY Segment;

-- 12. Customer with highest number of orders
SELECT Customer_Name, COUNT(DISTINCT Order_ID) AS num_orders
FROM superstore_clean
GROUP BY Customer_Name
ORDER BY num_orders DESC
LIMIT 1;
