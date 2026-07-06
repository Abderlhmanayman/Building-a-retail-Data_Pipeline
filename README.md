# 🚀 End-to-End Azure Data Engineering Pipeline

## 📌 Project Overview
This project demonstrates a comprehensive end-to-end data engineering pipeline built on Microsoft Azure. It implements the **Medallion Architecture** to extract, transform, and load (ETL) sales data, utilizing an automated **Incremental Load (Upsert)** strategy to ensure data consistency and eliminate duplicates. The final cleaned data is modeled as a One Big Table (OBT) and visualized using Power BI.

## 🏗️ Architecture & Technologies
*   **Data Lake / Transformation:** Azure Databricks (Python, Pandas)
*   **Orchestration:** Azure Data Factory (ADF)
*   **Data Warehouse / Serving Layer:** Azure SQL Database
*   **Business Intelligence:** Power BI

## ⚙️ Pipeline Workflow (Medallion Architecture)

1.  **Bronze Layer (Raw Data):**
    *   Extracted raw sales data (CSV) from Azure Storage.
    *   Implemented a Watermark-based incremental load logic to fetch only new records.
2.  **Silver Layer (Cleansed & Merged):**
    *   Processed data using Azure Databricks.
    *   Merged new incoming records with existing data, handling missing values and standardizing formats.
3.  **Gold Layer (Serving / OBT):**
    *   Orchestrated via Azure Data Factory.
    *   Utilized Lookup activities to fetch the old watermark.
    *   Used the **Copy Data Activity with Upsert behavior** to write data into Azure SQL Database, preventing duplicates using `order_id` as the primary key.
    *   Executed a Stored Procedure to dynamically update the watermark table for the next pipeline run.
4.  **Data Visualization:**
    *   Connected Power BI to Azure SQL Database via Direct Query/Import.
    *   Created interactive dashboards displaying total sales KPIs, category performance, and geographical distribution.

## 💡 Key Learnings & Features
*   Designing and implementing a robust Incremental Load pattern.
*   Handling dynamic content and parameters within Azure Data Factory.
*   Structuring data using the One Big Table (OBT) approach for optimized BI performance.
*   Writing clean, maintainable Python and SQL code.
