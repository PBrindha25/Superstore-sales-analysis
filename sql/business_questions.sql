#Q1: Profit by category

SELECT category,
ROUND(SUM(sales),2) AS total_sales,
ROUND(SUM(profit),2) AS total_profit,
ROUND(100.0*SUM(profit)/SUM(sales),1) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

#Q2: Yearly sales growth

SELECT order_year,
ROUND(SUM(sales),2) AS total_sales,
ROUND(100.0*(SUM(sales)-LAG(SUM(sales)) OVER (ORDER BY order_year))
/LAG(SUM(sales)) OVER (ORDER BY order_year),1) AS growth_pct
FROM orders
GROUP BY order_year
ORDER BY order_year;

#Q3: Top 10 customers

SELECT customer_name,
COUNT(DISTINCT order_id) AS orders,
ROUND(SUM(sales),2) AS total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

#Q4: Sub-categories with lowest profit

SELECT sub_category,
ROUND(SUM(sales),2) AS total_sales,
ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 5;

#Q5: Effect of discounts on profit

SELECT CASE WHEN discount=0 THEN '1. No discount'
WHEN discount<=0.2 THEN '2. up to 20%'
ELSE '3. Over 20%' END AS discount_band,
COUNT(*) AS order_lines,
ROUND(SUM(profit),2) AS total_profit,
ROUND(AVG(profit),2) AS avg_profit
FROM orders 
GROUP BY discount_band
ORDER BY discount_band;

#Q6: Which sub-categories get the highest average discounts, and does that explain why some lose money?

SELECT sub_category,
ROUND(AVG(discount)*100,1) AS avg_discount_pct,
ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY avg_discount_pct DESC;