USE business_db;

SELECT COUNT(*) FROM sales_data;

SELECT SUM(sales) AS total_revenue
FROM sales_data;

SELECT SUM(profit) AS total_profit
FROM sales_data;

SELECT region, SUM(sales) AS revenue
FROM sales_data
GROUP BY region
ORDER BY revenue DESC;

SELECT region, SUM(profit) AS profit
FROM sales_data
GROUP BY region
ORDER BY profit DESC;

SELECT product,
       SUM(sales) AS revenue,
       SUM(profit) AS profit
FROM sales_data
GROUP BY product
ORDER BY profit DESC;

SELECT YEAR(order_date) AS year,
       SUM(sales) AS revenue
FROM sales_data
GROUP BY YEAR(order_date)
ORDER BY year;
