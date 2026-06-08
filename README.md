# Azure Adventure Works Data Pipeline

An end-to-end data engineering project built on Microsoft Azure, transforming raw Adventure Works sales data into an interactive Power BI dashboard using a medallion architecture (Bronze → Silver → Gold).

---

## Architecture

![Pipeline Architecture](screenshots/overview.png)

| Layer | Tool | Description |
|---|---|---|
| Ingestion (Bronze) | Azure Data Factory | Dynamic pipeline ingests raw CSV files from GitHub into ADLS Gen2 bronze layer |
| Transformation (Silver) | Databricks + PySpark | Data cleaned and transformed |
| Serving (Gold) | Synapse Analytics | External tables created for reporting |
| Visualization | Power BI | Interactive dashboard with 4 report pages |

---

## Tech Stack

- **Azure Data Factory** — dynamic parameterized pipeline (Lookup → ForEach → DynamicCopy) using `git.json` to ingest CSV files from GitHub into ADLS Gen2
- **Azure Data Lake Storage Gen2** — raw and transformed data storage
- **Azure Databricks** — PySpark transformations
- **Azure Synapse Analytics** — serverless SQL pool, external tables
- **Power BI Desktop** — dashboard and data modeling
- **GitHub** — version control

---

## Dashboard Pages

| Page | Description |
|---|---|
| Overview | Total Revenue (24.91M), Orders (25K), Quantity (84K), Revenue by Year |
| Product Analysis | Revenue by Category and Subcategory |
| Customer Analysis | Top 10 Customers by Revenue, Revenue by Gender |
| Regional Analysis | Revenue by Country and Continent |

---

## Data Model

Star schema with 1 fact table and 6 dimension tables:

- **Fact:** `extsales` — order transactions
- **Dimensions:** `extcustomers`, `extproducts`, `extcalendar`, `extterritories`, `extprod_cat`, `extprod_subcat`

---

## Project Structure

```
azure-adventure-works-pipeline/
│
├── README.md
├── powerbi/
│   └── adventure_works_dashboard.pbix  # Power BI dashboard
├── synapse/
│   ├── create-schema.sql               # Gold schema setup
│   ├── create-views-gold.sql           # Gold layer views
│   └── create-external-table.sql       # External table definitions
├── databricks/
│   └── silver_layer.ipynb              # PySpark transformation notebook
├── adf/
│   └── git.json                        # ADF dynamic pipeline parameters
└── screenshots/
    ├── overview.png
    ├── product-analysis.png
    ├── customer-analysis.png
    ├── regional-analysis.png
    ├── adf_pipeline.png
    ├── adf_source.png
    ├── adf_sink.png
    └── adf_lookup.png
```

---

## Key Findings

- **Bikes** account for the majority of total revenue (~95%), led by Road Bikes and Mountain Bikes
- **United States** and **Australia** are the top revenue-generating countries
- Revenue grew consistently from **2015 to 2016** before stabilizing in 2017
- Gender split is nearly equal — **50.23% Female, 49.14% Male**

---

## Setup & Reproduction

1. Clone this repository
2. Set up Azure resources: ADLS Gen2, ADF, Databricks, Synapse Analytics
3. Update `adf/git.json` with your GitHub raw CSV file URLs
4. Run ADF pipeline — Lookup reads `git.json`, ForEach loops through each URL, DynamicCopy ingests each file into ADLS Gen2 bronze layer
5. Run Databricks notebook (`databricks/silver_layer.ipynb`) to transform data into silver layer — update Cell 4 with your own credentials
6. Execute Synapse SQL scripts in order: Schema → Views → External Tables
7. Open `powerbi/adventure_works_dashboard.pbix` in Power BI Desktop and update data source credentials

---

*Built as a portfolio project following the Azure Data Engineering pipeline tutorial by Ansh Lamba.*
