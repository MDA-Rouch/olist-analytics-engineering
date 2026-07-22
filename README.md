# Olist Analytics Engineering Project

End-to-end Analytics Engineering project built with dbt, DuckDB and Power BI using the Brazilian Olist e-commerce dataset.

---

## Project Overview

This project demonstrates an end-to-end Analytics Engineering workflow, from raw CSV files to business-ready dashboards.

The objective was to transform raw e-commerce data into a clean and documented dimensional model following Analytics Engineering best practices.

The project includes:

- Layered dbt architecture (staging, intermediate and marts)
- Star schema modeling
- Automated data quality tests
- dbt documentation
- Interactive Power BI dashboards for business insights

## Business Objectives

The project focuses on answering key business questions such as:

- How much revenue is generated?
- How does revenue evolve over time?
- Which product categories generate the highest sales?
- Which customer states generate the most revenue?
- How efficient is the delivery process?
- Are orders delivered on time?

## Tech Stack

- **Analytics Engineering:** dbt
- **Database:** DuckDB
- **Language:** SQL
- **Visualization:** Power BI
- **Version Control:** Git & GitHub
- **Development Environment:** VS Code

## Project Architecture

The project follows a layered dbt architecture that transforms raw Olist datasets into analytics-ready dimensional models.

The workflow is organized into four logical layers:

- **Staging** – cleaning, renaming and standardizing raw datasets.
- **Intermediate** – business transformations and reusable models.
- **Marts** – star schema composed of fact and dimension tables.

<img src="images/dbt_lineage_graph.png" width="1000">

## Dashboard

### Executive Overview

This dashboard provides a high-level view of business performance through key metrics and trends, including:

- Revenue
- Orders
- Customers
- Average Order Revenue
- Monthly Revenue
- Revenue by Product Category
- Revenue by Customer State

<img src="images/executive_dashboard.png" width="1000">

### Logistics Performance

This dashboard focuses on operational performance and delivery efficiency, including:

- Average delivery time
- Average delivery delay
- On-time delivery rate
- Average freight cost

<img src="images/logistics_dashboard.png" width="1000">

## Data Model

The semantic model follows a star schema, with fact tables connected to shared dimensions to support efficient analytics and reporting.

<img src="images/pbi_data_model.png" width="1000">

## Data Quality

Data quality is enforced using built-in dbt tests.

Implemented tests include:

- Primary key uniqueness
- Not null constraints
- Referential integrity checks where appropriate

Documentation was also generated using dbt Docs.

## Project Structure

```text
.
├── analyses/
├── exports/
├── images/
├── macros/
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│       ├── dimensions/
│       └── facts/
├── seeds/
├── snapshots/
├── tests/
├── dbt_project.yml
├── OlistPBI.pbix
└── README.md
```

The project follows the standard dbt project structure, separating data preparation, business transformations, dimensional modeling, testing, documentation, and reporting into dedicated components.

## How to Run

### Prerequisites

- Python 3.12+
- dbt Core
- dbt DuckDB
- DuckDB

### Installation

Clone the repository:

```bash
git clone https://github.com/your-username/olist-analytics-engineering.git
cd olist-analytics-engineering
```

Run the project:

```bash
dbt run
```

Run data quality tests:

```bash
dbt test
```

Generate documentation:

```bash
dbt docs generate
dbt docs serve
```

## Future Improvements

Potential next steps for this project include:

- Add payment analytics using the staged payments dataset.
- Integrate customer review analytics.
- Deploy the project on a cloud data warehouse (Snowflake, BigQuery or PostgreSQL).
- Automate testing and deployment using GitHub Actions.

## Acknowledgements

This project uses the public Olist Brazilian E-Commerce dataset available on Kaggle.

It was built as a portfolio project to demonstrate Analytics Engineering best practices using dbt, DuckDB, and Power BI.