### EDA

--==========================================

--1.Magnutude analysis

--=================================

### 1. Question
What are the key overall business KPIs and summary metrics across the supply chain orders dataset?

### Output
| measure_name | measure_value |
| :--- | ---: |
| Total Sales | 36,784,734.31 |
| Active Customers | 20,652 |
| Active Department | 11 |
| Avg days for shipping | 3.5 |
| Unique product count | 118 |
| Total Order | 180,519 |
| Max order item discount | 500 |
| Min order item discount | 0 |

### Key Insight
* **Scale & Volume:** The business generated **$36.78M** in total sales across **180,519 orders** from **20,652 active customers**
* **Product & Operations:** Sales span **11 departments** and **118 unique products**, with an average shipping time of **3.5 days**.
* **Discount Range:** Order item discounts range from **$0** to **$500**, indicating a mix of full-price purchases and high-value promotional orders.


--=========================

--Measure exploration

--==========================

### 2. Question
How many customers in the database have never placed any orders?

### Output
| customer_count |
| ---: |
| 0 |

### Key Insight
* **Full Engagement / Clean Referential Integrity:** Every customer record in `dim_customers` is associated with at least one order in `fact_orders`, resulting in **0** inactive or non-ordering customers.
* **Data Modeling Note:** Because `dim_customers` is likely derived directly from transactional order data, this result also confirms there are no orphaned customer records in the Gold layer warehouse



### 3. Question
How many unique countries have orders been shipped to?

### Output
| order_country |
| ---: |
| 164 |

### Key Insight
* **Global Footprint:** Orders are shipped to **164 unique countries**, confirming a broad international supply chain network.

### 4. Question
Which is the 2nd highest-priced product in the catalog?

### Output
| product_name | product_price |
| :--- | ---: |
| Dell Laptop | 1,500 |

### Key Insight
* **Price Gap:** The 2nd highest-priced product is the **Dell Laptop** at **$1,500.00**, the highest-priced item (**Sole E35 Elliptical** at **$1,999.99**)

### 5. Question
Who is the highest-spending customer based on total sales?

###  Output
| customer_key | customer_name | total_sales |
| ---: | :--- | ---: |
| 783 | Mary Smith | 10,524.17 |

### Key Insight
* **Top Spender:** **Mary Smith** (`customer_key: 783`) is the highest-spending customer with **$10,524.17** in total sales.


### 6. Question
Which top 3 countries generate the highest number of orders?

### Output
| order_country | English Name | order_count |
| :--- | :--- | ---: |
| Estados Unidos | United States | 24,840 |
| Francia | France | 13,222 |
| Mexico | Mexico | 13,172 |

### Key Insight
* **Leading Market:** The **United States (`Estados Unidos`)** leads by a wide margin with **24,840 orders**—nearly **1.9x** the volume of the second-place market.
* **Close Second & Third:** **France (`Francia`)** and **Mexico** are almost tied for second place at **13,222** and **13,172 orders**, respectively (a difference of just **50 orders**).


### 7.Question
Which top 3 departments generate the highest total sales?

### Output
| department_name | total_sales |
| :--- | ---: |
| Fan Shop | 17,113,870.54 |
| Apparel | 7,976,255.08 |
| Golf | 4,609,028.22 |

### Key Insight
* **Dominant Department:** **Fan Shop** is the clear revenue leader with **$17.11M** in total sales—more than **2.1x** the sales of **Apparel** ($7.98M) and **3.7x** that of **Golf** ($4.61M).
