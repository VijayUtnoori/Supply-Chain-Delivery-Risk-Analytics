--SQL ANALYSIS EDA And SQL


--==========================================
--1.Magnutude analysis
--=================================
SELECT 'Total Sales' AS measure_name,ROUND(SUM(sales),2) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Total Order' AS measure_name,COUNT(order_id) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Active Customers' AS measure_name,COUNT(DISTINCT(customer_key)) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Active Department' AS measure_name,COUNT(DISTINCT(department_key)) AS measure_value FROM workspace.gold.fact_orders
UNION ALL 
SELECT 'Max order item discount' AS measure_name,MAX(order_item_discount) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Max order item discount' AS measure_name,MIN(order_item_discount) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Avg days for shipping' AS measure_name,ROUND(AVG(days_for_shipping_real),2) AS measure_value FROM workspace.gold.fact_orders
UNION ALL
SELECT 'Unique product count' AS measure_name,COUNT(DISTINCT(product_id)) AS measure_value FROM workspace.gold.dim_products;



--=========================
--Measure exploration
--==========================
--Count customer who never placed any orders 
SELECT
    COUNT(C.customer_key) AS customer_count
FROM workspace.gold.dim_customers C
LEFT JOIN workspace.gold.fact_orders O
    ON O.customer_key = C.customer_key
WHERE O.customer_key IS NULL;

--
--Count the number of unique countries where orders were shipped
SELECT
    COUNT(DISTINCT(order_country)) AS order_country 
FROM workspace.gold.dim_regions;


--Find out which is the 2nd highest priced product
SELECT
     product_name,
     product_price
FROM workspace.gold.dim_products
ORDER BY product_price DESC
LIMIT 1 OFFSET 1;


--Find out which is the 2nd lowest priced product
SELECT
     product_name,
     product_price
FROM workspace.gold.dim_products
ORDER BY product_price ASC
LIMIT 1 OFFSET 1;

--Find out the moat spend customer
SELECT
 C.customer_key,
 C.customer_name,
 ROUND(SUM(sales),2) AS total_sales
FROM workspace.gold.dim_customers C
LEFT JOIN workspace.gold.fact_orders O
    ON O.customer_key = C.customer_key
GROUP BY C.customer_key,C.customer_name
ORDER BY total_sales DESC
LIMIT 1;

---Find out TOP 3  country order comes the most
SELECT
    order_country,
    COUNT(*) AS order_count
FROM workspace.gold.dim_regions R
LEFT JOIN workspace.gold.fact_orders O
    ON R.location_key = O.location_key
GROUP BY order_country
ORDER BY order_count DESC
LIMIT 3;


--Find out TOP 3  department sales  the most
SELECT 
    department_name,
   ROUND(SUM(sales),2) AS total_sales
FROM workspace.gold.dim_department D
LEFT JOIN workspace.gold.fact_orders O
    ON D.department_key = O.department_key
GROUP BY department_name
ORDER BY total_sales DESC
LIMIT 3;

















