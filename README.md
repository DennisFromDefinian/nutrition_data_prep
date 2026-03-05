
# Nutrition Data Pipeline for Oracle AI Prototype

This project prepares the **USDA National Nutrient Database for Standard Reference (SR-Legacy)** for use in an Oracle AI and analytics prototype built on **Oracle 26ai Database and Oracle Analytics Cloud (OAC)**.

The goal is to demonstrate how publicly available datasets can be transformed into an **analytics-ready dataset** suitable for **machine learning, AI experimentation, and analytics dashboards**.

Source dataset:  
https://catalog.data.gov/dataset/usda-national-nutrient-database-for-standard-reference-legacy-release-d1570

---

# Project Purpose

The USDA SR-Legacy dataset contains detailed nutritional information for thousands of foods. However, it is distributed in a format optimized for archival distribution rather than modern analytics workflows.

This project implements a simple pipeline to:

1. Normalize the raw dataset
2. Load the data into Oracle 26ai
3. Model the data for analytics and AI experimentation

The resulting dataset supports demonstrations of:

- Oracle Analytics Cloud dashboards
- Machine learning models
- clustering and classification experiments
- semantic search and AI assistants
- data science workflows in OCI

---

# Source Dataset Overview

The SR-Legacy dataset contains multiple relational tables describing foods and their nutrient composition.

Examples include:

| Table | Description |
|------|-------------|
| FOOD_DES | Master list of foods and descriptions |
| FD_GROUP | Food category classifications |
| NUT_DATA | Nutrient values for foods |
| NUTR_DEF | Nutrient definitions and units |
| WEIGHT | Typical serving sizes |
| LANGUAL | Standardized food classification codes |
| DERIV_CD | Nutrient derivation methods |
| SRC_CD | Data source categories |
| DATA_SRC | Detailed source references |
| DATSRCLN | Links nutrients to source references |
| FOOTNOTE | Supplemental notes |

Nutrient values are typically reported **per 100g edible portion**, which provides a consistent basis for comparison across foods.

---

# Data Processing Workflow

The pipeline consists of several steps.

## 1. Download Raw Dataset

The USDA dataset is downloaded from Data.gov and extracted locally.

The source files are ASCII `.txt` files with:

- caret (`^`) field delimiters
- tilde (`~`) text qualifiers

These formats require preprocessing before loading into Oracle.

---

## 2. Normalize Data to CSV

A local script converts the raw files into standard CSV files.

Transformations include:

- converting `^` delimiters to commas
- removing tilde text wrappers
- normalizing encoding to UTF-8
- preserving table structure

Output is a clean set of CSV files, one per table.

Example output structure:

```
nutrition_data_prep/
 ├ raw/
 │   └ original USDA files
 └ csv/
     ├ FOOD_DES.csv
     ├ NUT_DATA.csv
     ├ NUTR_DEF.csv
     └ ...
```

---

## 3. Upload Data to OCI Object Storage

The normalized CSV files are uploaded to **OCI Object Storage**, which serves as a staging layer between preprocessing and database ingestion.

Example bucket structure:

```
bucket
 └ sr_legacy
    └ csv
       ├ FOOD_DES.csv
       ├ NUT_DATA.csv
       └ ...
```

Object Storage allows Oracle databases to ingest large datasets efficiently and securely.

---

## 4. Create Table Structures in Oracle 26ai

Using the SR-Legacy documentation, corresponding table structures are created in Oracle 26ai.

Key design goals include:

- preserving primary keys
- maintaining relational structure
- matching appropriate data types
- supporting efficient analytics queries

---

## 5. Load Data Using DBMS_CLOUD

Data is imported into Oracle using the `DBMS_CLOUD.COPY_DATA` procedure.

This method loads files directly from OCI Object Storage into database tables.

Authentication uses **OCI Resource Principals**, allowing secure access without storing credentials in scripts.

---

## 6. Model Data for Analytics

The original dataset is highly normalized. To make the data easier to analyze, we create an **analytics view** that combines key tables.

Example view:

```
VW_FOOD_FEATURES_100G
```

This view provides:

- one row per food item
- food category
- nutritional attributes such as calories, protein, fat, vitamins, and minerals
- values normalized to **100g edible portion**

This structure is ideal for:

- Oracle Analytics dashboards
- machine learning models
- clustering food by nutritional profile
- AI-driven queries

---

# Example Use Cases

Once loaded into Oracle 26ai, the dataset can support a variety of AI and analytics experiments:

- clustering foods by nutrient profile
- nutritional similarity search
- semantic food search using embeddings
- diet recommendation models
- interactive analytics dashboards

---

# Project Structure

```
nutrition_data_prep/

raw/                # Original USDA dataset files
scripts/            # Data normalization scripts
csv/                # Normalized CSV outputs

sql/
  create_tables.sql
  load_data.sql
  create_view.sql

README.md
```

---

# Technologies Used

- Oracle 26ai Database
- Oracle Cloud Infrastructure (OCI)
- OCI Object Storage
- DBMS_CLOUD
- Oracle Analytics Cloud
- Python (for data normalization)

---

# Notes

This project is intended for **educational and demonstration purposes** as part of an **Oracle AI prototype workflow**.

The USDA SR-Legacy dataset is publicly available and widely used for nutrition research and analytics.

---

# License

This project uses publicly available USDA data.  
Refer to the original dataset page for licensing details.
