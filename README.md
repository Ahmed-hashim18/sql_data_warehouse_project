# SQL Data Warehouse Project

Hi, I'm **Ahmed Hashim**. This repository represents a deliberate, high-conviction pivot into **Data Engineering**
following **8 years of real-world operational and business experience**.Although this is my first end-to-end SQL project, I am approaching it with production-minded discipline—prioritizing clean architecture,
strict `snake_case` naming conventions, transparent documentation, and reproducible workflows inspired by [Data with Baraa](https://www.youtube.com/@DataWithBaraa)'s SQL project series.

---

## Project Requirements

### 1. Building the Data Warehouse (Data Engineering)

#### Objective
Design and implement a modern, maintainable data warehouse on **Microsoft SQL Server** to consolidate operational sales data, establish a single source of truth, and enable reliable analytical reporting and executive decision-making.

#### Specifications
- **Data Sources:** Ingest raw datasets from two operational systems (**ERP** and **CRM**) provided as CSV files into `datasets/`.
- **Data Quality & Cleansing:** Profile, standardize, and resolve data anomalies (nulls, duplicates, formatting inconsistencies, and referential mismatches) prior to downstream consumption.
- **Data Integration & Modeling:** Integrate multi-source data into a structured **Medallion Architecture** (`bronze`, `silver`, and `gold` layers) culminating in an analytics-ready model.
- **Scope & Refresh Strategy:** Focus on the latest snapshot dataset; historical slowly changing dimension (SCD Type 2) tracking is out of scope for this phase.
- **Documentation & Governance:** Maintain clear architecture diagrams, `snake_case` naming standards, and data catalog documentation to align engineering, analytics, and business stakeholders.

---

### 2. BI: Analytics & Reporting (Data Analytics — Next Phase)

#### Objective
Build SQL-driven analytical layers and reporting queries to deliver actionable, decision-grade insights across:
- **Customer Behavior** (cohort activity, purchasing cadence, retention, and value segments)
- **Product Performance** (revenue contribution, margin profiles, and catalog velocity)
- **Sales Trends** (period-over-period growth, seasonality, and regional dynamics)

These deliverables are designed to equip stakeholders with consistent KPIs that support strategic planning and commercial execution.

---

## Repository Structure
- `datasets/` — Source CSV files (`crm`, `erp`).
- `docs/` — Requirements, naming conventions, architecture diagrams (`draw.io`), and data catalog notes.
- `scripts/` — Database initialization, DDL definitions, and ETL/load procedures across `bronze`, `silver`, and `gold`.
- `tests/` — Data quality assertions and reconciliation checks.
