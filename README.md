# Data Warehouse Project (Bronze → Silver → Gold)
## Overview

This project demonstrates the implementation of a modern Data Warehouse using a three-layer architecture:

- Bronze Layer – Raw data ingestion

- Silver Layer – Data cleaning & transformation

- Gold Layer – Business-ready analytics layer

The final Gold layer is modeled using a Star Schema, containing:

2 Dimension Tables

1 Fact Table

The project was built by following and extending concepts from Baraa’s data engineering tutorial.

## Architecture

The warehouse follows the Medallion Architecture pattern:

### Bronze Layer

Purpose: Store raw data exactly as received from source systems.

**Characteristics:**

- Minimal transformations

- Original data types preserved

- Serves as a historical and recovery layer

Tables:

- `bronze.crm_cust_info`

- `bronze.crm_prd_info`

- `bronze.crm_sales_details`

- `bronze.erp_cust_az12`

- `bronze.erp_loc_a101`

- `bronze.erp_px_cat_g1v2`

### Silver Layer

Purpose: Clean and standardize data.

Transformations Performed:

- Data type corrections

- Null handling (COALESCE)

- Deduplication using ROW_NUMBER()

- Data standardization (e.g., gender, marital status)

- Date validation

- Business rule validation for sales calculations

This layer ensures:

- Consistency

- Accuracy

- Reliability for analytics

### Gold Layer (Star Schema)

The Gold layer is designed for analytics and reporting using a Star Schema model.

### Star Schema Structure
#### Dimension Tables

- `dim_customer`

- `dim_product`

#### Fact Table

- `fact_sales`

#### Design Principles:

- Fact table contains measurable metrics (sales, quantity, price)

- Dimension tables contain descriptive attributes

- Surrogate keys used where applicable

- Optimized for BI tools and reporting

## Technologies Used

- PostgreSQL

- SQL (DDL, DML, Window Functions)

- Star Schema modeling

- ETL logic using SQL procedures

## Learning Outcomes

Through this project, I learned:

1. How to structure a scalable data warehouse

2. The difference between raw, transformed, and analytical layers

3. How to design and implement a Star Schema

4. Best practices for SQL-based ETL pipelines

## 📌 Credits

This project was built using datasets and guidance from **Baraa’s Data Engineering tutorial**.
