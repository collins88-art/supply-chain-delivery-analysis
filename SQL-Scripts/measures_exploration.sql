--MEASURES
SELECT TOP 100 *  FROM gold.fact_order_items
--Find the total sales
SELECT SUM(sales)AS Total_Sales FROM gold.fact_order_items

--Total order items sold
SELECT SUM(order_item_quantity) AS Total_items_sold FROM gold.fact_order_items

--Total profit
SELECT SUM(order_profit_per_order) AS Total_profit FROM gold.fact_order_items
--The average selling price
SELECT AVG(product_price) AS Avg_list_price FROM gold.dim_product

--The total orders
SELECT COUNT(order_id) AS total_orders FROM gold.fact_order_items

SELECT COUNT(DISTINCT order_id) AS total_orders FROM gold.fact_order_items

--Total order items
SELECT COUNT(DISTINCT order_item_id) AS total_order_iems FROM gold.fact_order_items

--Total products
SELECT COUNT(product_card_id) FROM gold.dim_product

--Total customers
SELECT COUNT(customer_id) AS total_customers FROM gold.dim_customer
--Total customers that has placed an order
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM gold.fact_order_items

--GENERATE A SIMPLE TO SEE ALL THE RESULT IN ONE PLACE
SELECT 'Total_Sales' AS Measure_Name, SUM(sales)AS Measure_Value FROM gold.fact_order_items
UNION ALL
SELECT 'Total_Quantity',SUM(order_item_quantity)  FROM gold.fact_order_items
UNION ALL
SELECT 'Total_Profit', SUM(order_profit_per_order)  FROM gold.fact_order_items
UNION ALL
SELECT 'Avg_List_Price',AVG(product_price)  FROM gold.dim_product
UNION ALL
SELECT 'Total_Orders', COUNT(DISTINCT order_id) FROM gold.fact_order_items
UNION ALL
SELECT'Total_Order_Items', COUNT(DISTINCT order_item_id) FROM gold.fact_order_items
UNION ALL
SELECT 'Total_Products', COUNT(product_name) FROM gold.dim_product
UNION ALL
SELECT 'Total_Customers', COUNT(customer_id) FROM gold.dim_customer


