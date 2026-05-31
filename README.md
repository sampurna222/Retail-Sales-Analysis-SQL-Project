# 🛒 Retail Sales Analysis SQL Project

## 📌 Project Overview

**Project Title:** Retail Sales Analysis  
**Tools Used:** SQL, PostgreSQL  
**Database:** `SQL_pro`

This project demonstrates fundamental SQL skills used in real-world data analytics workflows. It covers database creation, data cleaning, exploratory data analysis (EDA), and business-driven querying to extract actionable insights from retail sales data.

The objective is to showcase practical SQL techniques commonly used by data analysts to understand customer behavior, sales performance, and product trends.

---

## 🎯 Objectives

- Create and manage a retail sales database.
- Perform data cleaning and quality checks.
- Conduct exploratory data analysis (EDA).
- Solve business problems using SQL queries.
- Generate insights from customer and sales data.

---

## 🗂️ Database Schema

### Database Creation

```sql
CREATE DATABASE SQL_pro;
```

### Table Creation

```sql
CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
```

---

## 🧹 Data Cleaning & Exploration

The dataset was examined for:

- Total records
- Unique customers
- Product categories
- Missing or null values

### Key Queries

```sql
SELECT COUNT(*) FROM retail_sales;

SELECT COUNT(DISTINCT customer_id)
FROM retail_sales;

SELECT DISTINCT category
FROM retail_sales;
```

### Null Value Check

```sql
SELECT *
FROM retail_sales
WHERE sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL;
```

### Remove Null Records

```sql
DELETE FROM retail_sales
WHERE sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL;
```

---

## 📊 Business Questions Solved

### 1. Sales on a Specific Date

```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### 2. Clothing Sales in November 2022 (Quantity ≥ 4)

```sql
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
AND quantity >= 4;
```

### 3. Total Sales by Category

```sql
SELECT
    category,
    SUM(total_sale) AS net_sale,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;
```

### 4. Average Age of Beauty Customers

```sql
SELECT
    ROUND(AVG(age),2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';
```

### 5. High-Value Transactions (>1000)

```sql
SELECT *
FROM retail_sales
WHERE total_sale > 1000;
```

### 6. Transactions by Gender and Category

```sql
SELECT
    category,
    gender,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;
```

### 7. Best Selling Month of Each Year

```sql
SELECT
    year,
    month,
    avg_sale
FROM
(
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER(
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rank
    FROM retail_sales
    GROUP BY 1,2
) t
WHERE rank = 1;
```

### 8. Top 5 Customers by Sales

```sql
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

### 9. Unique Customers per Category

```sql
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;
```

### 10. Orders by Shift

```sql
WITH hourly_sales AS
(
    SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift
    FROM retail_sales
)

SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sales
GROUP BY shift;
```

---

## 🔍 Key Insights

### Customer Demographics
- Customers span multiple age groups.
- Sales are distributed across different product categories.

### High-Value Purchases
- Several transactions exceeded ₹1000, indicating premium spending behavior.

### Sales Performance
- Monthly sales trends reveal seasonal fluctuations and peak-performing periods.

### Customer Behavior
- Top customers contribute significantly to overall revenue.
- Certain categories attract a larger customer base than others.

---

## 📈 Reports Generated

### Sales Summary
- Category-wise sales performance
- Revenue distribution
- Customer demographics

### Trend Analysis
- Monthly sales patterns
- Time-based order distribution
- Peak sales periods

### Customer Insights
- Top spending customers
- Unique customer count by category
- Purchase behavior analysis

---

## 🏆 Skills Demonstrated

- SQL Query Writing
- Data Cleaning
- Data Exploration (EDA)
- Aggregate Functions
- Window Functions
- Common Table Expressions (CTEs)
- Business Analysis
- Data Reporting

---

## 🚀 How to Run This Project

### Clone Repository

```bash
git clone https://github.com/sampurna222/Retail-Sales-Analysis-SQL-Project.git
```

### Navigate to Project Folder

```bash
cd Retail-Sales-Analysis-SQL-Project
```

### Create Database

Run the SQL script to create:

- Database
- Tables
- Data Records

### Execute Analysis Queries

Run the queries from:

```text
analysis_queries.sql
```

to reproduce all findings and insights.

---

## 👨‍💻 About Me

I'm **Sampurna**, an aspiring **Data Analyst and Data Science student** passionate about transforming raw data into meaningful insights.

### Skills
- SQL
- Python
- Data Analysis
- Data Visualization
- Statistics
- Machine Learning (Beginner)
---
⭐ If you found this project useful, consider giving it a star on GitHub!
