CREATE DATABASE IF NOT EXISTS retail_orders;
USE retail_orders;
DROP TABLE IF EXISTS superstore_raw;
CREATE TABLE superstore_raw (
  Row_ID INT,
  Order_ID VARCHAR(50),
  Order_Date VARCHAR(50),  -- import as text first
  Ship_Date VARCHAR(50),   -- import as text first
  Ship_Mode VARCHAR(50),
  Customer_ID VARCHAR(50),
  Customer_Name VARCHAR(200),
  Segment VARCHAR(50),
  Country VARCHAR(50),
  City VARCHAR(100),
  State VARCHAR(100),
  Postal_Code VARCHAR(20),
  Region VARCHAR(50),
  Product_ID VARCHAR(50),
  Category VARCHAR(50),
  Sub_Category VARCHAR(50),
  Product_Name VARCHAR(300),
  Sales DECIMAL(12,2),
  Quantity INT,
  Discount DECIMAL(5,2),
  Profit DECIMAL(12,2)
);
SELECT COUNT(*) FROM superstore_raw;   -- total rows
-- Total rows
SELECT COUNT(*) FROM superstore_raw;

-- Check for NULL values in important columns
SELECT COUNT(*) FROM superstore_raw WHERE Order_Date IS NULL;
SELECT COUNT(*) FROM superstore_raw WHERE Sales IS NULL;

-- Look at distinct date formats (to detect inconsistencies)
SELECT DISTINCT Order_Date FROM superstore_raw LIMIT 20;

-- Check duplicates
SELECT Order_ID, COUNT(*) 
FROM superstore_raw
GROUP BY Order_ID
HAVING COUNT(*) > 1;
