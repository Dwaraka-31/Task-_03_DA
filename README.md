# Task 3: Superstore Sales Analysis using SQL

## 📌 Project Overview
This project analyzes the **Superstore dataset** using SQL in MySQL Workbench.  
The goal is to clean raw sales data, remove inconsistencies, and extract meaningful business insights.  

## 🛠️ Tools Used
- **MySQL Workbench** → for database management and queries  
- **Kaggle Superstore Dataset** → source dataset  
- **GitHub** → project hosting and version control  

## 🔄 Workflow

### **1. Data Import**
- Imported the raw `superstore.csv` into MySQL Workbench  
- Created table `superstore_raw` using `create_tables.sql`  

### **2. Data Cleaning**
Performed cleaning in `data_cleaning.sql`:
- Removed duplicates  
- Fixed inconsistent date formats (`11/8/14`, `2014-11-08`, etc.)  
- Handled NULL values  
- Created a final clean table `superstore_clean`  

### **3. Data Analysis**
Insights generated in `analysis_queries.sql`:
- 📊 Top customers by sales  
- 🌍 Sales by region & segment contribution  
- 📦 Profitability by category & product  
- 📈 Sales trends (yearly & monthly)  
- ⚠️ Identified loss-making products  

## 📊 Example Queries
```sql

## In this task i worked on SQL concepts as SELECT, WHERE, GROUPBY, HAVING, ORDER BY and LIMIT.I also wrote some example queries using these conditions.

-- Top 10 Customers by Sales
SELECT Customer_Name, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;

-- Yearly Sales Trend
SELECT YEAR(Order_Date) AS order_year, SUM(Sales) AS total_sales
FROM superstore_clean
GROUP BY YEAR(Order_Date)
ORDER BY order_year;


