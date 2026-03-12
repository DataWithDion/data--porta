# Cafe Sales Data Cleaning Project

## Project Overview

This project focuses on cleaning and preparing a messy café sales dataset using SQL.
The goal is to transform raw transactional data into a reliable dataset suitable for analysis and business reporting.

The dataset contained several data quality issues including:

* inconsistent column names
* invalid values such as `ERROR` and `UNKNOWN`
* missing transaction dates
* potential duplicate transactions
* incorrect or missing calculated totals

Using SQL, these issues were identified and resolved through a structured data cleaning workflow.

---

# Objectives

The main objectives of this project were:

* Inspect and understand the dataset structure
* Create a backup of the original data
* Standardize column naming conventions
* Detect duplicate transactions
* Replace invalid values with NULL
* Forward-fill missing transaction dates
* Validate transaction totals using business logic
* Perform data quality checks
* Generate summary statistics to understand the dataset
* Produce a final clean dataset for analysis

---

# Dataset

The dataset represents café sales transactions and includes the following fields:

| Column           | Description                            |
| ---------------- | -------------------------------------- |
| Transaction_ID   | Unique identifier for each transaction |
| Transaction_Date | Date when the purchase occurred        |
| Item             | Product purchased                      |
| Quantity         | Number of items sold                   |
| Price_Per_Unit   | Price per item                         |
| Total_Spent      | Total transaction value                |
| Payment_Method   | Payment method used                    |
| Location         | Store location                         |

---

# Data Cleaning Process

The cleaning workflow followed several steps to ensure the dataset became reliable and analysis-ready.

## 1. Data Inspection

The dataset was first inspected to understand its structure and contents.

Key queries used:

* `SELECT * FROM dirty_cafe_sales`
* `DESCRIBE dirty_cafe_sales`

---

## 2. Data Backup

A backup of the raw dataset was created before performing any transformations to prevent data loss.

```sql
CREATE TABLE dirty_cafe_sales_backup AS
SELECT * FROM dirty_cafe_sales;
```

---

## 3. Column Standardization

Column names were standardized using snake_case formatting for better readability and consistency.

Examples:

```
Transaction ID → Transaction_ID
Price Per Unit → Price_Per_Unit
Total Spent → Total_Spent
```

---

## 4. Duplicate Detection

Duplicate transactions were identified using a window function:

```sql
ROW_NUMBER() OVER (PARTITION BY Transaction_ID)
```

No duplicate records were found in the dataset.

---

## 5. Cleaning Invalid Values

Invalid entries such as:

```
ERROR
UNKNOWN
```

were replaced with `NULL` values across relevant columns to prepare the data for further processing.

---

## 6. Forward Filling Missing Dates

Some transactions had missing dates.

To handle this, a forward filling technique using SQL window functions was implemented to propagate the last known valid transaction date to subsequent missing records.

This was achieved using:

* `COUNT()` window grouping
* `FIRST_VALUE()` window function

This ensured chronological consistency in the dataset.

---

## 7. Business Logic Validation

Transaction totals were validated using the business rule:

```
Total_Spent = Price_Per_Unit × Quantity
```

This step ensures that transaction values accurately reflect the products purchased.

---

## 8. Data Type Standardization

Key columns were converted to appropriate data types:

* `Transaction_Date` → DATE
* `Total_Spent` → DOUBLE

This ensures compatibility with analytical queries and visualization tools.

---

## 9. Data Quality Checks

Several validation checks were performed to assess the dataset after cleaning, including:

* missing values
* dataset size
* column completeness

---

## 10. Data Profiling

Basic profiling metrics were calculated to better understand the dataset:

* total transactions
* number of unique items
* number of payment methods
* number of store locations
* average transaction value
* minimum and maximum transaction values

---

## Final Output

A clean dataset was generated:

```
cafe_sales_clean
```

This dataset is now suitable for:

* exploratory data analysis
* dashboard creation
* business insights

---

# SQL Techniques Used

This project demonstrates several important SQL skills:

* Window Functions
* Data Cleaning Techniques
* Data Validation
* Data Profiling
* Table Creation and Backup
* Column Standardization
* NULL Handling

---

# Project Structure

```
Cafe-Sales-Data-Cleaning
│
├── dataset
│   └── dirty_cafe_sales.csv
│
├── sql
│   ├── 01_data_inspection.sql
│   ├── 02_data_backup.sql
│   ├── 03_standardize_columns.sql
│   ├── 04_duplicate_check.sql
│   ├── 05_data_cleaning.sql
│   ├── 06_forward_fill_dates.sql
│   ├── 07_data_validation.sql
│   ├── 08_fix_data_types.sql
│   ├── 09_data_quality_checks.sql
│   ├── 10_data_profiling.sql
│   └── 11_create_clean_dataset.sql
│
└── README.md
```

---

# Future Work

Possible next steps for this dataset include:

* performing exploratory data analysis (EDA)
* identifying top-selling products
* analyzing revenue trends over time
* building interactive dashboards in Tableau

---

# Tools Used

* SQL (MySQL)
* GitHub
* Data Cleaning Techniques
* Window Functions
