-- =====================================================
-- DATA CLEANING SCRIPT FOR SUPERSTORE DATASET
-- =====================================================

USE retail_orders;

-- 1. Check total rows
SELECT COUNT(*) AS total_rows FROM superstore_raw;

-- 2. Check for NULLs in important columns
SELECT 
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS null_order_date,
    SUM(CASE WHEN Ship_Date IS NULL THEN 1 ELSE 0 END) AS null_ship_date,
    SUM(CASE WHEN Customer_Name IS NULL THEN 1 ELSE 0 END) AS null_customer_name,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS null_sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS null_profit
FROM superstore_raw;

-- 3. Remove duplicate rows (if any) by keeping distinct
CREATE TABLE superstore_nodup AS
SELECT DISTINCT * FROM superstore_raw;

-- 4. Standardize Order_Date into DATE format
ALTER TABLE superstore_nodup ADD Clean_Order_Date DATE;

UPDATE superstore_nodup
SET Clean_Order_Date = 
    CASE 
        WHEN Order_Date LIKE '%/%/%' AND LENGTH(Order_Date) = 8
            THEN STR_TO_DATE(Order_Date, '%m/%d/%y')
        WHEN Order_Date LIKE '%/%/%' AND LENGTH(Order_Date) = 10
            THEN STR_TO_DATE(Order_Date, '%m/%d/%Y')
        ELSE STR_TO_DATE(Order_Date, '%Y-%m-%d')
    END;

-- 5. Standardize Ship_Date into DATE format
ALTER TABLE superstore_nodup ADD Clean_Ship_Date DATE;

UPDATE superstore_nodup
SET Clean_Ship_Date = 
    CASE 
        WHEN Ship_Date LIKE '%/%/%' AND LENGTH(Ship_Date) = 8
            THEN STR_TO_DATE(Ship_Date, '%m/%d/%y')
        WHEN Ship_Date LIKE '%/%/%' AND LENGTH(Ship_Date) = 10
            THEN STR_TO_DATE(Ship_Date, '%m/%d/%Y')
        ELSE STR_TO_DATE(Ship_Date, '%Y-%m-%d')
    END;

-- 6. Create final clean table
CREATE TABLE superstore_clean AS
SELECT 
    Row_ID,
    Order_ID,
    Clean_Order_Date AS Order_Date,
    Clean_Ship_Date AS Ship_Date,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Profit
FROM superstore_nodup
WHERE Customer_Name IS NOT NULL;   -- example cleaning rule

-- 7. Quick checks on clean table
SELECT COUNT(*) AS total_rows_clean FROM superstore_clean;
SELECT * FROM superstore_clean LIMIT 10;
