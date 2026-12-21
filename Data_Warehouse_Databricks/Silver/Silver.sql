CREATE OR REPLACE TABLE workspace.silver.data_co_supply_chain_clean
USING DELTA
AS
WITH rename_and_selected AS(
    SELECT
    `Type` AS payment_type,
    `Days for shipping (real)` AS days_for_shipping_real,
    `Days for shipment (scheduled)` AS days_for_shipment_scheduled,
    `Benefit per order` AS benefit_per_order,
    `Sales per customer` AS sales_per_customer,
    `Delivery Status` AS delivery_status,
    `Late_delivery_risk` AS late_delivery_risk,
    `Category Id` AS category_id,
    `Category Name` AS category_name,
    `Customer City` AS customer_city,
    `Customer Country` AS customer_country,
    `Customer Fname` AS customer_fname,
    `Customer Id` AS customer_id,
    `Customer Lname` AS customer_lname,
    `Customer Segment` AS customer_segment,
    `Customer State` AS customer_state,
    `Customer Street` AS customer_street,
    `Customer Zipcode` AS customer_zipcode,
    `Department Id` AS department_id,
    `Department Name` AS department_name,
    `Latitude` AS latitude,
    `Longitude` AS longitude,
    `Market` AS market,
    `Order City` AS order_city,
    `Order Country` AS order_country,
    `Order Customer Id` AS order_customer_id,
    `order date (DateOrders)` AS order_date,
    `Order Id` AS order_id,
    `Order Item Cardprod Id` AS order_item_cardprod_id,
    `Order Item Discount` AS order_item_discount,
    `Order Item Discount Rate` AS order_item_discount_rate,
    `Order Item Id` AS order_item_id,
    `Order Item Product Price` AS order_item_product_price,
    `Order Item Profit Ratio` AS order_item_profit_ratio,
    `Order Item Quantity` AS order_item_quantity,
    `Sales` AS sales,
    `Order Item Total` AS order_item_total,
    `Order Profit Per Order` AS order_profit_per_order,
    `Order Region` AS order_region,
    `Order State` AS order_state,
    `Order Status` AS order_status,
    `Product Card Id` AS product_card_id,
    `Product Category Id` AS product_category_id,
    `Product Name` AS product_name,
    `Product Price` AS product_price,
    `shipping date (DateOrders)` AS shipping_date,
    `Shipping Mode` AS shipping_mode
    FROM workspace.bronze.data_co_supply_chain_dataset
),
cleaned AS(
    SELECT 
    DISTINCT order_id,
    order_item_id,
    TRIM(initcap(payment_type)) AS payment_type,
    days_for_shipping_real,
    days_for_shipment_scheduled,
    ROUND(benefit_per_order,2) AS benefit_per_order,
    ROUND(sales_per_customer,2) AS sales_per_customer,
    TRIM(initcap(delivery_status)) AS delivery_status,
    late_delivery_risk,
    TRIM(initcap(category_name)) AS category_name,
    TRIM(customer_city) AS customer_city,
    TRIM(customer_country) AS customer_country,
    TRIM(customer_fname) AS customer_fname,
    TRIM(customer_lname) AS customer_lname,
    category_id,
    customer_id,
    TRIM(customer_segment) AS customer_segment,
    TRIM(customer_state) AS customer_state,
    customer_street,
    customer_zipcode,
    department_id,
    TRIM(department_name) AS department_name,
    latitude,
    longitude,
    TRIM(market) AS market,
    TRIM(regexp_replace(translate(order_city,'áéíóúüñÁÉÍÓÚÜÑ', 'aeiouunAEIOUUN'),'[^a-zA-Z ]', '')) AS order_city,
    TRIM(regexp_replace(translate(order_country,'áéíóúüñÁÉÍÓÚÜÑ', 'aeiouunAEIOUUN'),'[^a-zA-Z ]','')) AS order_country,
    TRIM(regexp_replace(translate(order_state,'áéíóúüñÁÉÍÓÚÜÑ', 'aeiouunAEIOUUN'),'[^a-zA-Z ]','')) AS order_state,
    order_customer_id AS order_customer_id,
    order_date,
    order_item_cardprod_id,
    ROUND(order_item_discount,2) AS order_item_discount,
    ROUND(order_item_discount_rate,2) AS order_item_discount_rate,
    ROUND(order_item_product_price,2) AS order_item_product_price,
    ROUND(order_item_profit_ratio,2) AS order_item_profit_ratio,
    order_item_quantity,
    ROUND(sales,2) AS sales,
    ROUND(order_item_total,2) AS order_item_total,
    ROUND(order_profit_per_order,2) AS order_profit_per_order,
    order_region,
    TRIM(initcap(order_status)) AS order_status,
    product_card_id,
    product_category_id,
    TRIM(initcap(product_name)) AS product_name,
    ROUND(product_price,2) AS product_price,
    shipping_date,
    TRIM(shipping_mode) AS shipping_mode
    FROM rename_and_selected
)
SELECT * FROM cleaned;


---2ND TABLE
CREATE OR REPLACE TABLE workspace.silver.tokenized_access_logs_clean
USING DELTA
AS 
WITH column_selection AS (
  SELECT DISTINCT
    `Product` AS product_name,
    `Category` AS category_name,
    `Date` AS access_timestamp,
    `Month` AS access_month,
    `Hour` AS access_hour,
    `Department` AS department_name,
    `ip` AS ip_address
  FROM workspace.bronze.tokenized_access_logs
),
cleaned AS (
  SELECT
    TRIM(INITCAP(product_name)) AS product_name,
    TRIM(INITCAP(category_name)) AS category_name,
    to_timestamp(TRIM(access_timestamp), 'M/d/yyyy H:mm') AS access_timestamp,
    TO_DATE(to_timestamp(TRIM(access_timestamp), 'M/d/yyyy H:mm')) AS access_date,
    TRIM(INITCAP(access_month)) AS access_month,
    CAST(access_hour AS INT) AS access_hour,
    TRIM(INITCAP(department_name)) AS department_name
  FROM column_selection
)
SELECT * FROM cleaned;


--DATA INFORMATION
DESCRIBE TABLE workspace.silver.data_co_supply_chain_clean;

DESCRIBE TABLE workspace.silver.tokenized_access_logs_clean;

--dataset count silver
SELECT COUNT(*) FROM workspace.silver.data_co_supply_chain_clean;
SELECT COUNT(*) FROM workspace.silver.tokenized_access_logs_clean;

--dataset count bronze
SELECT COUNT(*) FROM workspace.bronze.data_co_supply_chain_dataset;
SELECT COUNT(*) FROM workspace.bronze.tokenized_access_logs;





