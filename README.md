# Supply Chain Analytics using MySQL

## Project Overview
This project focuses on analyzing supply chain and logistics data using MySQL.  
The goal is to understand shipment performance, customer behavior, and logistics efficiency using real-world, multi-table data.

The project emphasizes **relational thinking, clean SQL, and business-oriented insights**, rather than complex statistics.

---

## Business Context
Supply chain teams need visibility into:
- Shipment costs and delivery performance
- Customer satisfaction and lead times
- Logistics efficiency across regions

This analysis simulates how a data analyst would work with imperfect but realistic operational data.

---

## Dataset
Source: Kaggle – Supply Chain Logistics Dataset  
The dataset contains three tables:
- `shipment` – shipment-level operational data
- `customer` – customer orders and satisfaction data
- `logistics_performance` – aggregated logistics KPIs by date and region

The tables are related analytically (date and region based) rather than through strict foreign keys, reflecting real-world data structures.

---

## Tools & Skills Used
- MySQL (Command Line)
- SQL (Joins, Aggregations, Grouping)
- Relational Schema Design
- Business Insight Generation

---

## Analysis Performed
- Delivery status and operational performance review
- Customer segmentation and satisfaction trends
- Regional logistics performance evaluation
- Fuel price impact on freight costs

---

## Project Files

- **schema.sql**  
  Defines the database structure and creates all required tables (`shipments`, `customers`, `logistics_performance`). The schema is designed to be realistic without forcing artificial relationships.

- **data_load.sql**  
  Contains SQL commands to load CSV files into MySQL tables using `LOAD DATA LOCAL INFILE`, representing the data ingestion step.

- **analysis.sql**  
  Includes all SQL queries used for analysis, covering shipment operations, customer insights, logistics KPIs, and cross-table date-level analysis.

- **insights.md**  
  Summarizes key findings from the analysis in clear business language, highlighting cost drivers, delays, and customer experience patterns.

---

## Key Takeaways
- Customer satisfaction is closely tied to lead time.
- Fuel price fluctuations have a visible impact on shipment costs.
- Not all data relationships are direct, requiring analytical judgment rather than forced joins.

---

## Notes
This project was intentionally designed to reflect real-world data challenges such as incomplete relationships and aggregated metrics, making it suitable for entry-level Data Analyst and Data Engineering interviews.