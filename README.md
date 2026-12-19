# SQL Data Warehouse Project

A modern SQL Server data warehouse implementation structured around the Medallion Architecture (`bronze`, `silver`, and `gold` layers) to consolidate CRM and ERP datasets into an analytics-ready model. Inspired by [Data with Baraa](https://www.youtube.com/@DataWithBaraa)'s SQL project series, this repository emphasizes clean `snake_case` conventions, reproducible workflows, and clear documentation.

---

## About Me

I am **Ahmed Hashim**, transitioning into **Data Engineering** after **8 years of executive and operational leadership in contracting** (including board-level oversight). Across sales, procurement, accounting, inventory, banking operations, and PR, I worked directly with the reporting gaps and delayed visibility that slow down executive decisions. Although this is my first end-to-end SQL project, I am building it with production-minded discipline—prioritizing architecture clarity, data quality, and maintainable engineering habits.

---

## Project Requirements

### 1. Building the Data Warehouse (Data Engineering)

#### Objective
Design and implement a maintainable data warehouse on **Microsoft SQL Server** to consolidate operational sales data, establish a single source of truth, and support reliable analytical reporting and decision-making.

#### Specifications
- **Data Sources:** Ingest raw datasets from operational **ERP** and **CRM** systems provided as CSV files into `datasets/`.
- **Data Quality & Cleansing:** Profile, standardize, and resolve anomalies (nulls, duplicates, formatting inconsistencies, and referential mismatches) prior to downstream consumption.
- **Data Integration & Modeling:** Integrate multi-source data across `bronze`, `silver`, and `gold` layers into a structured, analytics-ready model.
- **Scope & Refresh Strategy:** Focus on the latest snapshot dataset; historical slowly changing dimension (SCD Type 2) tracking is out of scope for this phase.
- **Documentation & Governance:** Maintain architecture diagrams, `snake_case` naming standards, and data catalog documentation to align engineering, analytics, and business stakeholders.

---

### 2. BI: Analytics & Reporting (Data Analytics — Next Phase)

#### Objective
Build SQL-driven analytical layers and reporting queries to deliver actionable, decision-grade insights across:
- **Customer Behavior:** Cohort activity, purchasing cadence, retention, and value segments.
- **Product Performance:** Revenue contribution, margin profiles, and catalog velocity.
- **Sales Trends:** Period-over-period growth, seasonality, and regional dynamics.

These deliverables are designed to equip stakeholders with consistent KPIs supporting strategic planning and commercial execution.

---

## Repository Structure

- `datasets/` — Source CSV files (`crm`, `erp`).
- `docs/` — Requirements, naming conventions, architecture diagrams (`draw.io`), and data catalog notes.
- `scripts/` — Database initialization, DDL definitions, and ETL/load procedures across `bronze`, `silver`, and `gold`.
- `tests/` — Data quality assertions and reconciliation checks.


## Data Architecture
![Data Warehouse Architecture](docs/data_architecture.webp)

## Bronze Layer Data Flow
![Bronze Layer Data Flow](docs/bronze_dataflow.webp)
