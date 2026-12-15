CREATE DATABASE flipkart_project;
USE flipkart_project;

SELECT COUNT(*) AS total_rows FROM flipkart_sales;

SELECT COUNT(order_id) AS total_orders,
SUM(quantity_sold) AS total_quantity,
ROUND(SUM(totalsales_inr),2) AS total_revenue,
ROUND(SUM(totalsales_inr)/ COUNT(order_id),2) AS avg_total_value,
ROUND(AVG(customer_rating),2) AS avg_rating FROM flipkart_sales;

ALTER TABLE flipkart_sales
RENAME COLUMN `ï»¿order_id` TO order_id;

SELECT 
category ,
COUNT(order_id) AS total_orders,
SUM(quantity_sold) AS total_quantity,
ROUND(SUM(totalsales_inr),2) AS total_revenue,
ROUND(SUM(totalsales_inr)/ COUNT(order_id),2) AS avg_total_value,
ROUND(AVG(customer_rating),2) AS avg_rating
 FROM flipkart_sales 
 GROUP BY category
 ORDER BY total_revenue DESC;
 
 
 -- Show product_name, category, total_quantity, total_revenue (rounded to 2 decimals), and avg_rating (rounded to 2 decimals). Sort by total_revenue DESC and return only the top 5.--
 SELECT 
	product_name,
    category,
    SUM(quantity_sold) AS total_quantity,
    ROUND(SUM(totalsales_inr),2) AS total_revenue,
	ROUND(AVG(customer_rating),2) AS avg_rating
    FROM flipkart_sales
    GROUP BY product_name, category
    ORDER BY total_revenue DESC
    LIMIT 5;


-- Show product_name, category, total_quantity, total_revenue (rounded to 2 decimals), and avg_rating (rounded to 2 decimals). Sort by total_revenue ASC and return only the bottom 5.--

 SELECT 
	product_name,
    category,
    SUM(quantity_sold) AS total_quantity,
    ROUND(SUM(totalsales_inr),2) AS total_revenue,
	ROUND(AVG(customer_rating),2) AS avg_rating
    FROM flipkart_sales
    GROUP BY product_name, category
    ORDER BY total_revenue ASC
    LIMIT 5;

-- TASK 3.4 Payment Method Analysis --

SELECT payment_method,
	COUNT(order_id) AS total_orders,
    ROUND(COUNT(order_id) * 100.0 / (SELECT COUNT(*) FROM flipkart_sales), 2) AS order_share_pct,
    ROUND(SUM(totalsales_inr), 2) AS total_revenue,
    ROUND(SUM(totalsales_inr) / COUNT(order_id),2) AS avg_order_value
FROM flipkart_sales
GROUP BY payment_method
ORDER BY total_orders DESC;


-- Task 3.5: Monthly Sales Trend & MoM Growth (CTE + LAG()) --


WITH monthly_sales AS(
SELECT order_month,
	COUNT(order_id) AS total_orders,
    ROUND(SUM(totalsales_inr), 2) AS monthly_revenue
    FROM flipkart_sales
    GROUP BY order_month
    ),
lagged_sales AS (
	SELECT order_month,
    total_orders,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY order_month) AS prev_month_revenue
    FROM monthly_sales
)
SELECT 
	order_month,
    total_orders,
    monthly_revenue,
    prev_month_revenue,
    ROUND((monthly_revenue - prev_month_revenue) * 100.0 / prev_month_revenue, 2) AS mom_growth_pct
    FROM lagged_sales
    ORDER BY order_month;

    
-- Task 3.6: Rating Tier Analysis (Final SQL Query)  let's ssee how much revenue is coming from Low-rated orders versus High-rated ones. --


 SELECT rating_tier,
 COUNT(order_id) AS total_orders,
 ROUND(COUNT(order_id)*100.0 / (SELECT COUNT(*) FROM flipkart_sales) ,2) AS order_share_pct,
 ROUND(SUM(totalsales_inr),2) AS total_revenue,
 ROUND(SUM(totalsales_inr) / COUNT(order_id),2) AS avg_order_value
 FROM flipkart_sales
 GROUP BY rating_tier
 ORDER BY total_revenue DESC;
 
 
SELECT COUNT(*) FROM flipkart_sales;







