--- MAGINITUDE ANAYSIS
-- Let's deep dive into Measure By Dimension

--Customer Distribution

--How many customers are in each segment?
SELECT  
customer_segment,
COUNT(customer_id) AS No_of_customers
FROM gold.dim_customer
GROUP BY customer_segment

--Which 10 states have the most customers?
SELECT TOP 10
customer_state,
COUNT(customer_id) AS No_of_customers
FROM gold.dim_customer
GROUP BY customer_state
ORDER BY No_of_customers DESC

--Total Sales and Total profit by segment
 SELECT 
 c.customer_segment,
 SUM( sales) AS Total_sales,
 SUM(order_profit_per_order) AS Total_profit
 FROM gold.fact_order_items AS f
 LEFT JOIN gold.dim_customer c
 ON f.customer_id=c.customer_id
 GROUP BY c.customer_segment

--Which 10 customers bring in the most sales?
SELECT TOP 10
c.customer_id,
c.customer_name,
SUM(f.sales) AS Total_sales
FROM gold.fact_order_items  f
LEFT JOIN gold.dim_customer c
ON f.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY Total_sales DESC 
 

--How many customers live in Puerto Rico vs the mainland US?
SELECT 
customer_country,
COUNT(customer_id) AS Total_customers
FROM gold.dim_customer
GROUP BY customer_country

--Product

--How many products are in each category and department?
SELECT * FROM gold.dim_product;

SELECT 
category_name,
COUNT(product_name) AS No_of_Products
FROM gold.dim_product
GROUP BY category_name
ORDER BY No_of_Products DESC

SELECT 
department_name,
COUNT(product_name) AS No_of_Products
FROM gold.dim_product
GROUP BY department_name
ORDER BY No_of_Products DESC

--Sales by category
SELECT 
p.category_name,
SUM(f.sales) AS Total_Sales 
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
ON f.product_card_id = p.product_card_id
GROUP BY p.category_name 
ORDER BY Total_Sales DESC


--Profit by category
SELECT 
p.category_name,
SUM(f.order_profit_per_order) AS Total_profit 
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
ON f.product_card_id = p.product_card_id
GROUP BY p.category_name 
ORDER BY Total_profit DESC

--Top 10 products by sales
SELECT TOP 10
p.category_name,
SUM(f.sales) AS Total_Sales 
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
ON f.product_card_id = p.product_card_id
GROUP BY p.category_name 
ORDER BY Total_Sales DESC

--Bottom 10 products by profit (the loss-makers)
SELECT TOP 10
p.category_name,
SUM(f.order_profit_per_order) AS Total_profit 
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
ON f.product_card_id = p.product_card_id
GROUP BY p.category_name 
ORDER BY Total_profit 

--	Geography
--	TotalSales and total orders by market
SELECT market FROM gold.dim_geography

SELECT 
g.market,
SUM(f.sales) AS total_sales,
COUNT(DISTINCT f.order_id) AS total_orders
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_geography AS g
ON f.geography_id =g.geography_id
GROUP BY g.market
ORDER BY total_sales,total_orders DESC

--Sales by order region
SELECT 
g.order_region,
SUM(f.sales) AS total_sales
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_geography AS g
ON f.geography_id =g.geography_id
GROUP BY g.order_region
ORDER BY total_sales DESC

--Top 10 delivery countries by sales
SELECT TOP 10
g.order_country,
SUM(f.sales) AS total_sales
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_geography AS g
ON f.geography_id =g.geography_id
GROUP BY g.order_country
ORDER BY total_sales DESC


--Which countries have high sales but low profit?
SELECT
g.order_country,
SUM(f.sales) AS total_sales,
SUM(f.order_profit_per_order) AS total_profit
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_geography AS g
ON f.geography_id =g.geography_id
GROUP BY g.order_country
ORDER BY total_sales DESC , total_profit ASC 

--How many countries sit in each market?

 --Total Sales by country
 SELECT
 g.order_country,
 SUM(f.sales) AS total_sales
 FROM gold.fact_order_items AS f
 LEFT JOIN gold.dim_geography AS g
 ON f.geography_id=g.geography_id
 GROUP BY g.order_country 
 ORDER BY total_sales DESC

 --Total Sales by customer home country
 SELECT
 c.customer_country,
 SUM(f.sales) AS total_sales
 FROM gold.fact_order_items AS f
 LEFT JOIN gold.dim_customer AS c
 ON f.customer_id=c.customer_id
 GROUP BY c.customer_country 
 ORDER BY total_sales DESC


 --Shipping 
 --Orders by shipping mode
 SELECT * FROM gold.dim_shipping;

 SELECT
 s.shipping_mode,
 COUNT(DISTINCT f.order_id) AS total_orders
 FROM gold.fact_order_items as f
 LEFT JOIN gold.dim_shipping AS s
 ON f.shipping_id = s.shipping_id
 GROUP BY s.shipping_mode
 ORDER BY total_orders DESC  

--Sales by shipping mode

 SELECT
 s.shipping_mode,
 COUNT(DISTINCT f.sales) AS total_sales
 FROM gold.fact_order_items as f
 LEFT JOIN gold.dim_shipping AS s
 ON f.shipping_id = s.shipping_id
 GROUP BY s.shipping_mode
 ORDER BY total_sales DESC  

--fact_order_items 

--Sales and orders by payment type
SELECT 
type,
COUNT(order_item_id) AS [total order items],
SUM(sales) AS Total_Sales
FROM gold.fact_order_items 
GROUP BY type


--Items by delivery status
SELECT 
delivery_status,
COUNT(order_item_id) AS [total order items]
FROM gold.fact_order_items 
GROUP BY delivery_status
ORDER BY [total order items] DESC
