
IF OBJECT_ID('gold.fact_order_items', 'U') IS NOT NULL DROP TABLE gold.fact_order_items;
GO
USE SupplyChainDB;
-- dim_customer
IF OBJECT_ID('gold.dim_customer', 'U') IS NOT NULL DROP TABLE gold.dim_customer;
GO
CREATE TABLE gold.dim_customer (
    customer_id       INT            NOT NULL PRIMARY KEY,
    customer_name     NVARCHAR(100)  NOT NULL,
    customer_segment  NVARCHAR(30)   NOT NULL,
    customer_city     NVARCHAR(100)  NOT NULL,
    customer_state    NVARCHAR(10)   NOT NULL,
    customer_country  NVARCHAR(50)   NOT NULL,
    customer_zipcode  VARCHAR(10)    NOT NULL,
    latitude          DECIMAL(9,6)   NOT NULL,
    longitude         DECIMAL(9,6)   NOT NULL
);
GO

-- dim_product
IF OBJECT_ID('gold.dim_product', 'U') IS NOT NULL DROP TABLE gold.dim_product;
GO
CREATE TABLE gold.dim_product (
    product_card_id   INT            NOT NULL PRIMARY KEY,
    product_name      NVARCHAR(200)  NOT NULL,
    category_id       INT            NOT NULL,
    category_name     NVARCHAR(100)  NOT NULL,
    department_id     INT            NOT NULL,
    department_name   NVARCHAR(100)  NOT NULL,
    product_price     DECIMAL(10,2)  NOT NULL
);
GO

-- dim_shipping
IF OBJECT_ID('gold.dim_shipping', 'U') IS NOT NULL DROP TABLE gold.dim_shipping;
GO
CREATE TABLE gold.dim_shipping (
    shipping_id       TINYINT        NOT NULL PRIMARY KEY,
    shipping_mode     VARCHAR(20)    NOT NULL,
    scheduled_days    TINYINT        NOT NULL
);
GO

-- dim_geography
IF OBJECT_ID('gold.dim_geography', 'U') IS NOT NULL 
DROP TABLE gold.dim_geography;
GO
CREATE TABLE gold.dim_geography (
    geography_id      INT            NOT NULL PRIMARY KEY,
    order_city        NVARCHAR(100)  NOT NULL,
    order_state       NVARCHAR(100)  NOT NULL,
    order_country     NVARCHAR(100)  NOT NULL,
    order_region      VARCHAR(50)    NOT NULL,
    market            VARCHAR(20)    NOT NULL
);
GO

-- CREATE FACT TABLE
CREATE TABLE gold.fact_order_items (
    order_item_id             INT            NOT NULL PRIMARY KEY,
    order_id                  INT            NOT NULL,
    customer_id               INT            NOT NULL REFERENCES gold.dim_customer(customer_id),
    product_card_id           INT            NOT NULL REFERENCES gold.dim_product(product_card_id),
    shipping_id               TINYINT        NOT NULL REFERENCES gold.dim_shipping(shipping_id),
    geography_id              INT            NOT NULL REFERENCES gold.dim_geography(geography_id),
    order_date                DATETIME2(0)   NOT NULL,
    shipping_date             DATETIME2(0)   NOT NULL,
    order_year                SMALLINT       NOT NULL,
    order_month               TINYINT        NOT NULL,
    order_weekday             VARCHAR(10)    NOT NULL,
    [type]                    VARCHAR(20)    NOT NULL,
    order_status              VARCHAR(30)    NOT NULL,
    order_status_group        VARCHAR(20)    NOT NULL,
    delivery_status           VARCHAR(30)    NOT NULL,
    late_delivery_risk        BIT            NOT NULL,
    days_for_shipping         TINYINT        NOT NULL,
    delivery_delay_days       SMALLINT       NOT NULL,
    order_item_quantity       SMALLINT       NOT NULL,
    order_item_discount       DECIMAL(12,2)  NOT NULL,
    order_item_discount_rate  DECIMAL(8,4)   NOT NULL,
    sales                     DECIMAL(10,2)  NOT NULL,
    order_item_total          DECIMAL(10,2)  NOT NULL,
    order_profit_per_order    DECIMAL(10,2)  NOT NULL,
    order_item_profit_ratio   DECIMAL(8,4)   NOT NULL,
    implied_cost              DECIMAL(10,2)  NOT NULL
);
GO