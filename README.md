# 🚚 Supply Chain & Delivery Risk Analytics

> **🚧 Status: Work in Progress (Active Development)**  
> This repository is currently under active construction. Modules, scripts, and dashboards are being built and documented incrementally.

---

## 📌 Project Overview

An end-to-end data engineering, analytics, and predictive modeling project designed to uncover operational bottlenecks, shipping delays, and delivery risk factors across a global supply chain.

By integrating raw transactional supply chain records and customer access logs into a **Microsoft Fabric Medallion Architecture** data warehouse, this project tracks end-to-end fulfillment performance and surfaces actionable insights through diagnostic SQL queries, a **Power BI** analytical dashboard, and a **Late Delivery Risk** classification model.

---

## 🎯 Business Objectives

* **Warehouse & Data Modeling:** Architect a scalable **Bronze → Silver → Gold** Medallion pipeline in Microsoft Fabric modeled into a clean **Galaxy Schema** (`Fact_Orders`, `Fact_Access_Logs`, and conformed dimensions).
* **Fulfillment & SLA Analysis:** Measure On-Time Delivery (OTD) rates, shipping mode performance, regional bottlenecks, and order-to-shipment lead times.
* **Risk & Revenue Impact:** Quantify financial exposure and customer segment impact caused by late or canceled deliveries.
* **Predictive Risk Scoring:** Build a classification model to flag high-risk shipments (`Late_delivery_risk`) before dispatch.

---

## 🛠️ Tech Stack

* **Data Warehouse & ETL:** Microsoft Fabric (Lakehouse / Warehouse, Dataflows / Pipelines, T-SQL)
* **Data Modeling:** Dimensional Modeling (Galaxy Schema), ERD Design (`draw.io` / `dbdiagram.io`)
* **Analytics & Querying:** T-SQL (CTEs, Window Functions, Aggregations, Data Quality Validation)
* **Business Intelligence:** Power BI Desktop, Power Query, DAX
* **Machine Learning:** Python (`Pandas`, `NumPy`, `Scikit-learn`) / KNIME
