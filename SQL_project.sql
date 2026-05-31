                          --Retail Sales Analysis--
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales 
		(
			transactions_id		INT PRIMARY KEY,
			sale_date			DATE,
			sale_time			TIME,
			customer_id	 		INT,
			gender				VARCHAR(15),
			age					INT,
			category			VARCHAR(15),
			quantiy				INT,
			price_per_unit		FLOAT,
			cogs				FLOAT,
			total_sale 			FLOAT

          );
		  
SELECT * FROM retail_sales
LIMIT 10

SELECT COUNT (*) FROM retail_sales

--Data Cleaning--
SELECT * FROM retail_sales
WHERE transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL

DELETE FROM retail_sales
WHERE transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL

--Data Exploration--

--How Many Sales Do We Have--
SELECT COUNT(*) AS total_sale FROM retail_sales;

--How Many Customers Do We Have--
SELECT COUNT(*) AS customers FROM retail_sales;

--How Many Unique Customers Do We Have--
SELECT COUNT(DISTINCT customer_id) AS total_sale FROM retail_sales;

--How Many Unique Categories Do We Have--
SELECT COUNT(DISTINCT category) AS total_sale FROM retail_sales;

--The Category Names--
SELECT DISTINCT category FROM retail_sales;

--Data Analysis--

--Write a SQL query to retrieve all columns for sales made on '2022-11-05'.
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
--Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022.
SELECT
    *
FROM retail_sales
WHERE category = 'Clothing'
    AND 
	TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
	AND
	quantiy>=4

--Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT 
	Category,
	SUM(total_sale) as net_sale
FROM retail_sales
GROUP BY 1
-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT
    AVG(age) AS average_age
FROM retail_sales
WHERE category = 'Beauty';
-- Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT *
FROM retail_sales
WHERE total_sale > 1000;
-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT
    category,
    gender,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY category, gender;
-- Write a SQL query to calculate the average sale for each month. Find out the best-selling month in each year.
SELECT
   EXTRACT (YEAR FROM sale_date) AS year,
   EXTRACT (MONTH FROM sale_date) AS month,
    AVG(total_sale) AS average_sale
FROM retail_sales
GROUP BY 1, 2
ORDER BY year, month;
-- Write a SQL query to find the top 5 customers based on the highest total sales.
WITH monthly_sales AS (
    SELECT
       EXTRACT (YEAR FROM sale_date) AS year,
       EXTRACT (MONTH FROM sale_date) AS month,
        SUM(total_sale) AS total_sales
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY year ORDER BY total_sales DESC) AS rnk
    FROM monthly_sales
) t
WHERE rnk = 1;
-- Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
-- Write a SQL query to create each shift and count the number of orders in each shift (Example: Morning <=12, Afternoon between 12 & 17, Evening >17).
WITH hourly_sale AS (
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
FROM hourly_sale
GROUP BY shift;
									--End--