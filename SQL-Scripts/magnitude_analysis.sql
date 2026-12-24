
--MAGNITUDE ANALYSIS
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
SELECT TOP 10 WITH TIES
    p.product_card_id,
    p.product_name,
    SUM(f.sales) AS total_sales
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
    ON f.product_card_id = p.product_card_id
GROUP BY p.product_card_id, p.product_name
ORDER BY total_sales DESC;

--Bottom 10 products by profit (the loss-makers)
SELECT TOP 10 WITH TIES
    p.product_card_id,
    p.product_name,
    SUM(f.order_profit_per_order) AS total_profit
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_product AS p
    ON f.product_card_id = p.product_card_id
GROUP BY p.product_card_id, p.product_name
ORDER BY total_profit ASC;

--	Geography
--	TotalSales and total orders by market

SELECT 
g.market,
SUM(f.sales) AS total_sales,
COUNT(DISTINCT f.order_id) AS total_orders
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_geography AS g
ON f.geography_id =g.geography_id
GROUP BY g.market
ORDER BY total_sales DESC, total_orders DESC;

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
WITH country_totals AS (
    SELECT
        g.order_country,
        SUM(f.sales) AS total_sales,
        SUM(f.order_profit_per_order) AS total_profit
    FROM gold.fact_order_items AS f
    LEFT JOIN gold.dim_geography AS g
        ON f.geography_id = g.geography_id
    GROUP BY g.order_country
)
SELECT
    order_country,
    total_sales,
    total_profit,
    CAST(100.0 * total_profit / NULLIF(total_sales, 0) AS DECIMAL(5,2)) AS margin_pct
FROM country_totals
WHERE total_sales > (SELECT AVG(total_sales) FROM country_totals)
ORDER BY margin_pct ASC;

--How many countries sit in each market?
SELECT
    market,
    COUNT(DISTINCT order_country) AS total_countries
FROM gold.dim_geography
GROUP BY market
ORDER BY total_countries DESC;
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
    SUM(f.sales) AS total_sales
FROM gold.fact_order_items AS f
LEFT JOIN gold.dim_shipping AS s
    ON f.shipping_id = s.shipping_id
GROUP BY s.shipping_mode
ORDER BY total_sales DESC;

--fact_order_items 

--Sales and orders by payment type
SELECT
    f.[type],
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(f.order_item_id)     AS total_order_items,
    SUM(f.sales)               AS total_sales
FROM gold.fact_order_items AS f
GROUP BY f.[type]
ORDER BY total_sales DESC;


--Items by delivery status
SELECT 
delivery_status,
COUNT(order_item_id) AS [total order items]
FROM gold.fact_order_items 
GROUP BY delivery_status
ORDER BY [total order items] DESC

--Late delivery by shipping mode
WITH orders AS (
    SELECT DISTINCT
        order_id, shipping_id, late_delivery_risk, days_for_shipping
    FROM gold.fact_order_items
    WHERE delivery_status <> 'Shipping canceled'
)
SELECT
    s.shipping_mode,
    COUNT(*) AS total_orders,
    SUM(CAST(o.late_delivery_risk AS INT)) AS late_orders,
    CAST(100.0 * SUM(CAST(o.late_delivery_risk AS INT)) / COUNT(*) AS DECIMAL(5,2)) AS late_pct,
    CAST(AVG(1.0 * o.days_for_shipping) AS DECIMAL(5,2)) AS avg_actual_days,
    MAX(s.scheduled_days) AS scheduled_days
FROM orders AS o
LEFT JOIN gold.dim_shipping AS s
    ON o.shipping_id = s.shipping_id
GROUP BY s.shipping_mode
ORDER BY late_pct DESC;