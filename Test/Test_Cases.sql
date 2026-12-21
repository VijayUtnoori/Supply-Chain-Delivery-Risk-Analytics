SELECT * FROM workspace.silver.data_co_supply_chain_clean;

SELECT 
MIN(order_date) AS min_date,
MAX(order_date) AS max_dateS
FROM workspace.silver.data_co_supply_chain_clean;

SELECT COUNT(*) FROM workspace.silver.data_co_supply_chain_clean;

SELECT SUM(sales) AS total_sales FROM workspace.silver.data_co_supply_chain_clean;

SELECT SUM(product_price) AS total_sales FROM workspace.silver.data_co_supply_chain_clean;

SELECT COUNT(*) AS total_rows FROM workspace.bronze.data_co_supply_chain_dataset;l


--------------------
--gold layer test
SELECT COUNT(*) AS total_rows,COUNT(DISTINCT customer_id) AS Customers FROM workspace.gold.dim_customers;

SELECT COUNT(*) AS total_rows,COUNT(DISTINCT product_category_key) AS product_and_customers FROM workspace.gold.dim_products;

SELECT COUNT(*) AS total_rows,COUNT(DISTINCT location_key) AS location_sum FROM workspace.gold.dim_regions;

SELECT COUNT(*) AS total_rows,COUNT(DISTINCT department_key) AS location_sum FROM workspace.gold.dim_department;

SELECT * FROM workspace.gold.dim_department;

SELECT * FROM workspace.gold.fact_orders;



SELECT 
  (SELECT COUNT(*) FROM workspace.bronze.data_co_supply_chain_dataset) AS bronze_rows,
  (SELECT COUNT(*) FROM workspace.silver.data_co_supply_chain_clean) AS silver_rows,
  (SELECT COUNT(*) FROM workspace.gold.fact_orders) AS gold_fact_rows;


SELECT 
  (SELECT COUNT(*) FROM workspace.bronze.tokenized_access_logs) AS bronze_rows,
  (SELECT COUNT(*) FROM workspace.silver.tokenized_access_logs_clean) AS silver_rows,
  (SELECT COUNT(*) FROM workspace.gold.fact_access_logs) AS gold_fact_rows;
