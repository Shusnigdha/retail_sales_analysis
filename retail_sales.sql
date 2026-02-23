CREATE TABLE retail_sales
(
transactions_id	int primary key,
sale_date date,  
sale_time time,
customer_id int,	
gender varchar(10),
age	int,
category varchar(15),	 
quantity int,
price_per_unit float,
cogs float,	
total_sale float
);

SELECT * from retail_sales;

SELECT COUNT(*) FROM retail_sales;

-- Data Cleaning :-
select * from retail_sales
where 
	transactions_id is null
	or	sale_date is null
	or	sale_time is null
	or customer_id is null
	or gender is null
	or age is null
	or category is null
	or quantity is null 
	or price_per_unit is null
	or cogs is null
	or total_sale is null;

DELETE FROM retail_sales
where 
	transactions_id is null
	or	sale_date is null
	or	sale_time is null
	or customer_id is null
	or gender is null
	or age is null
	or category is null
	or quantity is null 
	or price_per_unit is null
	or cogs is null
	or total_sale is null;

--Data Exploration :-

-- how many sales
SELECT COUNT(*) as total_sales FROM retail_sales;

-- how many unique customers
SELECT COUNT(DISTINCT customer_id) as total_customers FROM retail_sales;

-- how many unique categories
SELECT COUNT(DISTINCT category) as unique_categories FROM retail_sales;

-- Data Analysis & Busniess Insights :-

-- Product / Category Analysis :

-- total orders and sales for each category
SELECT category, COUNT(*) as total_orders, SUM(total_sale) as net_sale FROM retail_sales 
GROUP BY category;

-- avg age of customers purchasing from each category
SELECT category, AVG(age) as avg_customer_age FROM retail_sales 
GROUP BY category

-- avg quantity sold and price for each category
SELECT category, AVG(quantity) as avg_quantity_sold, AVG(price_per_unit) AS avg_price FROM retail_sales 
GROUP BY category;

-- Time Based Sales Analysis :

-- peak sales hour
SELECT EXTRACT(HOUR FROM sale_time) AS hour, SUM(total_sale) AS revenue FROM retail_sales
GROUP BY hour
ORDER BY revenue DESC;

-- sales by day of week
SELECT 
EXTRACT(DOW FROM sale_date) AS day_num,
TO_CHAR(sale_date, 'Day') AS day_name,
SUM(total_sale) AS revenue
FROM retail_sales
GROUP BY day_num, day_name
ORDER BY day_num;

-- sales by month
SELECT EXTRACT(MONTH FROM sale_date) AS month, SUM(total_sale) AS monthly_sales FROM retail_sales 
GROUP BY month ORDER BY month;

-- sales by year
SELECT EXTRACT(YEAR FROM sale_date) AS year, SUM(total_sale) AS yearly_sales FROM retail_sales 
GROUP BY year;

-- Customer Analysis :

-- top customers by revenue and quantity purchased
SELECT customer_id, SUM(total_sale) AS revenue, SUM(quantity) AS quant_purchased FROM retail_sales
GROUP BY customer_id 
ORDER BY revenue DESC

-- repeat customers
SELECT customer_id, COUNT(*) AS purchase_count FROM retail_sales
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- gender-wise sales
SELECT gender, SUM(total_sale) as revenue FROM retail_sales
GROUP BY gender

-- Profit Analysis :

-- total profit
SELECT SUM(total_sale - cogs) AS total_profit FROM retail_sales;

-- profit by category
SELECT category, SUM(total_sale - cogs) AS total_profit FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- profit margin %
SELECT SUM(total_sale - cogs) * 100.0 / SUM(total_sale) AS profit_margin FROM retail_sales;
