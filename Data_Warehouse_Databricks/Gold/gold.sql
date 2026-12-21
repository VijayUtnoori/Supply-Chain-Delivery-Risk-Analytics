CREATE OR REPLACE TABLE workspace.gold.dim_customers
USING DELTA
AS 
WITH customer_columns AS (
  SELECT DISTINCT
    customer_id, 
    customer_fname, 
    customer_lname,
    customer_segment,  
    customer_street, 
    customer_city, 
    customer_state, 
    customer_country, 
    customer_zipcode,
    latitude,
    longitude
  FROM workspace.silver.data_co_supply_chain_clean
),
cleaned AS (
  SELECT 
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    customer_id, 
    CONCAT_WS(' ', customer_fname, customer_lname) AS customer_name,
    customer_segment,  
    customer_street, 
    customer_city, 
    customer_state, 
    customer_country, 
    customer_zipcode,
    latitude,
    longitude
  FROM customer_columns
)
SELECT * FROM cleaned;

----========================================
CREATE OR REPLACE TABLE workspace.gold.dim_products
USING DELTA
AS 
WITH product_columns AS (
  SELECT DISTINCT
    product_card_id, 
    product_name,
    product_price,
    product_category_id, 
    category_name
  FROM workspace.silver.data_co_supply_chain_clean
),
cleaned AS (
  SELECT 
    ROW_NUMBER() OVER (ORDER BY product_card_id,product_category_id) AS product_category_key,
    product_card_id AS product_id,
    product_category_id AS category_id, 
    product_name,
    category_name,
    product_price
  FROM product_columns
)
SELECT * FROM cleaned;

SELECT * FROM workspace.gold.dim_products;

----========================================
CREATE OR REPLACE TABLE workspace.gold.dim_regions
USING DELTA
AS 
WITH region_columns AS (
  SELECT DISTINCT
    market,
    order_city,
    order_country,
    order_state,   
    order_region
  FROM workspace.silver.data_co_supply_chain_clean
),
cleaned AS (
  SELECT 
    ROW_NUMBER() OVER (ORDER BY market,order_city,order_country,order_state,order_region) AS location_key,
    market,
    order_city,
    order_country,
    order_state,   
    order_region
  FROM region_columns
)
SELECT * FROM cleaned;

--===========================
CREATE OR REPLACE TABLE workspace.gold.dim_department
USING DELTA
AS 
WITH department_columns AS (
  SELECT DISTINCT
    department_id,
    department_name
  FROM workspace.silver.data_co_supply_chain_clean
),
cleaned AS (
  SELECT 
    ROW_NUMBER() OVER (ORDER BY department_id) AS department_key,
    department_id,
    department_name
  FROM department_columns
)
SELECT * FROM cleaned;
---=======================================
CREATE OR REPLACE TABLE workspace.gold.fact_orders
USING DELTA
AS 
WITH order_columns AS (
  SELECT DISTINCT
    D.order_id,
    D.order_item_id,
    C.customer_key,
    D2.department_key,
    R.location_key,
    P.product_category_key,
    D.delivery_status,
    D.shipping_mode,
    D.order_status,
    D.benefit_per_order,
    D.sales_per_customer,
    D.order_item_discount,
    D.order_item_discount_rate,
    D.order_item_product_price,
    D.order_item_profit_ratio,
    D.order_item_quantity,
    D.sales,
    D.order_item_total,
    D.order_profit_per_order,
    D.product_price,
    TO_DATE(to_timestamp(TRIM(D.order_date), 'M/d/yyyy H:mm')) AS order_date,
    TO_DATE(to_timestamp(TRIM(D.shipping_date), 'M/d/yyyy H:mm')) AS shipping_date,
    D.days_for_shipping_real,
    D.days_for_shipment_scheduled,
    D.late_delivery_risk
  FROM workspace.silver.data_co_supply_chain_clean D
  LEFT JOIN workspace.gold.dim_customers C
    ON D.customer_id = C.customer_id
  LEFT JOIN workspace.gold.dim_products P
    ON D.product_card_id = P.product_id
    AND D.product_category_id = P.category_id
  LEFT JOIN workspace.gold.dim_department D2
    ON D.department_id = D2.department_id
  LEFT JOIN workspace.gold.dim_regions R
    ON D.market = R.market
    AND D.order_city = R.order_city
    AND D.order_country = R.order_country
    AND D.order_state = R.order_state
    AND D.order_region = R.order_region
)
SELECT * FROM order_columns;

--==========================================
CREATE OR REPLACE TABLE workspace.gold.fact_access_logs
USING DELTA
AS 
WITH access_logs AS (
  SELECT
    t2.product_category_key,
    t2.category_id,
    t2.product_id,
    t1.product_name,
    t1.category_name,
    t1.access_timestamp,
    t1.access_date,
    t1.access_hour,
    t1.access_month
  FROM workspace.silver.tokenized_access_logs_clean t1
  LEFT JOIN workspace.gold.dim_products t2
    ON t1.product_name = t2.product_name
    AND t1.category_name = t2.category_name
)
SELECT * FROM access_logs;
