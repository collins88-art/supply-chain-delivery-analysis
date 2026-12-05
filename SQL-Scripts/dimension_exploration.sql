Use SupplyChainDB;

-- Checking	the objects or tables in the database
SELECT * FROM INFORMATION_SCHEMA.TABLES

--Check columns in the table
SELECT * FROM INFORMATION_SCHEMA.COLUMNS

--Let's check for columns for specific tables
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_product'

--Let's check for dim_customers
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='dim_customer'

--Let's explore some of the dimension
--Explore all the countries our customers come from
SELECT DISTINCT
customer_country
FROM gold.dim_customer;

--Let's check for the city
SELECT DISTINCT
customer_city
FROM gold.dim_customer;

--Now let's check how our customers are segmented or
SELECT DISTINCT customer_segment FROM gold.dim_customer

-- ================
--Let's check for product
--How many different products do we have
SELECT DISTINCT product_name FROM gold.dim_product

--What about the product category
SELECT DISTINCT category_name FROM gold.dim_product

--Let's the two
SELECT DISTINCT category_name,product_name FROM gold.dim_product

--======================
-- Let's checks for geography table
SELECT * FROM gold.dim_geography

--Let's check for the order_country
SELECT DISTINCT order_country FROM gold.dim_geography;
SELECT DISTINCT order_city FROM gold.dim_geography

/*
Let's move Date dimension
--Check the duration of our business the time span
-- Last order and the most recent order and many more
*/

-- The first and last order date
-- How many years or months of sales are available
SELECT * FROM gold.fact_order_items

SELECT
MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(year,MIN(order_date),MAX(order_date)) as order_year_range,
DATEDIFF(month,MIN(order_date),MAX(order_date)) as order_months_range
FROM gold.fact_order_items

--Let's check the shipping date
-- months or days between them 
SELECT
MIN(shipping_date) AS first_shipped_item,
MAX(shipping_date) AS last_shipped_item,
DATEDIFF(DAY,MIN(shipping_date), MAX(shipping_date)) AS [Months]
FROM gold.fact_order_items


