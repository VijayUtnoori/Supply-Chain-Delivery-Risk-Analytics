# Supply Chain & Delivery Risk Analytics 🚧

> **Status: Work in Progress**  
> The Databricks SQL data warehouse (Bronze, Silver, and Gold layers) and Power BI data model are complete. Currently finalizing date formatting, DAX KPI measures, and interactive dashboard visuals.

---

## 📌 Project Overview

An end-to-end **data engineering and analytics project** built using the **DataCo Smart Supply Chain** dataset and web access logs. The goal is to build a scalable, SQL-driven **Medallion Architecture** in Databricks, transform raw operational and clickstream data into a validated Star Schema / Fact Constellation model, and surface actionable insights on delivery delays, late delivery risk, customer segments, sales performance, and product browsing behavior in Power BI.

---

## 🏗️ Architecture & Tech Stack

* **Data Warehouse & ETL:** Databricks SQL (Unity Catalog, Delta Lake)
* **Architecture:** Medallion Architecture (`Bronze` → `Silver` → `Gold`)
* **Data Modeling:** Fact Constellation (Galaxy Schema) with Surrogate Keys
* **BI & Visualization:** Microsoft Power BI (Power Query, Data Modeling, DAX)
* **Version Control:** Git & GitHub

---

## 🔄 Data Pipeline (Medallion Architecture)

### 1. Bronze Layer (`workspace.bronze`)
Raw ingestion of the DataCo supply chain orders dataset and tokenized web access logs (`469,977` raw log entries).

### 2. Silver Layer (`workspace.silver`)
Data cleaning, standardization, and validation:
* `data_co_supply_chain_clean` — Cleaned order, customer, product, region, and department records with standardized formatting and date parsing.
* `tokenized_access_logs_clean` — Deduplicated using `ip_address` via `SELECT DISTINCT`, removing `6,801` true duplicate entries while preserving **`463,176`** valid customer visits.

### 3. Gold Layer (`workspace.gold`)
Analytics-ready **Fact Constellation (Galaxy Schema)** consisting of **6 Delta tables**:

| Table Name | Type | Description |
| :--- | :--- | :--- |
| `dim_customers` | Dimension | Customer details, segment, address, and verified `latitude`/`longitude` coordinates |
| `dim_products` | Dimension | Conformed dimension linking products and categories to both orders and access logs |
| `dim_regions` | Dimension | Delivery destination geography (`market`, `order_region`, `order_country`, `order_state`, `order_city`) |
| `dim_department` | Dimension | Store departments (`department_id`, `department_name`) |
| `fact_orders` | Fact | Order-item transactions, shipping days (real vs. scheduled), profit, discounts, sales, and `late_delivery_risk` |
| `fact_access_logs` | Fact | **`463,176`** validated product page views (`ip_address` dropped for privacy & modeling) |



---

## 📂 Repository Structure

```text
Supply-Chain-Delivery-Risk-Analytics/
├── Data_Warehouse_Databricks/   # Medallion Architecture notebooks & architecture docs
├── Datasets/                    # Dataset references & sample files (large raw CSVs excluded)
├── Docs/                        # Data dictionary & schema documentation
├── Key_Insights/                # Analytical findings & business recommendations
├── Power_BI_Dashboard/          # Power BI (.pbix) file & dashboard screenshots
├── Sql_Analysis/                # Ad-hoc SQL exploration & validation queries
├── Sql_Scripts/                 # Bronze, Silver, and Gold Delta table SQL scripts
├── Test/                        # Data quality & row count verification scripts
└── README.md                    # Project documentation
