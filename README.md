# Olist-Ecommerce-Data-Analysis
End-to-End E-Commerce Data Analysis using PostgreSQL and Power BI
# Olist E-Commerce Sales and Customer Analytics

## Project Overview
This project provides an end-to-end data analysis solution for Olist, the largest department store in Brazilian marketplaces. By combining advanced PostgreSQL queries with interactive Power BI visualizations, the dashboard uncovers critical business insights regarding delivery performance, revenue drivers, customer retention, and review metrics.

---

## Dashboard Preview

![Executive Overview](dashboard_preview.png)

---

## Key Business Insights and Findings

* **Delivery Performance and SLA:** The overall average delivery time is 12.50 days, with a Late Delivery Rate of 8.11%. States such as Roraima (RR) and Amapá (AP) experience the highest delivery latencies (~30 days).
* **Revenue and Order Value:** Total generated revenue reached $13.59M across 99.44K orders, maintaining an Average Order Value (AOV) of $159.33.
* **Customer Satisfaction:** The business maintains a strong customer review average of 4.09 / 5.0, with the vast majority of reviews scoring 5 stars.
* **Top Categories:** Beauty & Health (`beleza_saude`) and Watches & Gifts (`relogios_presentes`) represent the highest revenue-generating product categories.

---

## Tech Stack and Tools Used
* **Database:** PostgreSQL (CTEs, Window Functions `RANK()`, Date Arithmetic, Aggregations)
* **Business Intelligence:** Power BI Desktop (DAX, Data Modeling, Custom Formatting)
* **Data Cleansing:** Power Query & SQL Data Quality Checks

---

## Repository Structure
```text
├── olist_analysis.sql           # Complete PostgreSQL analytical script
├── dashboard_preview.png        # Executive dashboard screenshot
└── README.md                    # Project documentation
