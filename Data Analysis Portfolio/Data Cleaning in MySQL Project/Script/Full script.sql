/*
=========================================================
PROJECT: Cafe Sales Data Cleaning

OBJECTIVE
Clean and prepare a messy cafe sales dataset by:
- inspecting the dataset
- creating a backup
- standardizing column names
- identifying duplicates
- forward filling missing dates
- recalculating totals using business rules
- validating the cleaned dataset
=========================================================
*/


-- =====================================================
-- 1. INSPECT DATA
-- =====================================================

SELECT *
FROM dirty_cafe_sales;

DESCRIBE dirty_cafe_sales;



-- =====================================================
-- 2. CREATE BACKUP
-- =====================================================

CREATE TABLE dirty_cafe_sales_backup AS
SELECT *
FROM dirty_cafe_sales;



-- =====================================================
-- 3. STANDARDIZE COLUMN NAMES
-- =====================================================

ALTER TABLE dirty_cafe_sales
RENAME COLUMN `Transaction ID` TO Transaction_ID,
RENAME COLUMN `Price Per Unit` TO Price_Per_Unit,
RENAME COLUMN `Total Spent` TO Total_Spent,
RENAME COLUMN `Payment Method` TO Payment_Method,
RENAME COLUMN `Transaction Date` TO Transaction_Date;



-- =====================================================
-- 4. CHECK FOR DUPLICATES
-- =====================================================

SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
           PARTITION BY Transaction_ID
           ORDER BY Transaction_ID
           ) AS row_num
    FROM dirty_cafe_sales
) duplicates
WHERE row_num > 1;

-- Result: No duplicates found



-- =====================================================
-- 5. CLEAN INVALID VALUES
-- =====================================================

UPDATE dirty_cafe_sales
SET Transaction_Date = NULL
WHERE Transaction_Date IN ('ERROR','UNKNOWN','');

UPDATE dirty_cafe_sales
SET Total_Spent = NULL
WHERE Total_Spent IN ('ERROR','UNKNOWN','');

UPDATE dirty_cafe_sales
SET Item = NULL
WHERE Item IN ('ERROR','UNKNOWN','');

UPDATE dirty_cafe_sales
SET Payment_Method = NULL
WHERE Payment_Method IN ('ERROR','UNKNOWN','');

UPDATE dirty_cafe_sales
SET Location = NULL
WHERE Location IN ('ERROR','UNKNOWN','');



-- =====================================================
-- 6. FORWARD FILL MISSING TRANSACTION DATES
-- =====================================================

WITH date_groups AS (
    SELECT
        Transaction_ID,
        Transaction_Date,
        COUNT(Transaction_Date)
        OVER (ORDER BY Transaction_ID) AS grp
    FROM dirty_cafe_sales
),

filled_dates AS (
    SELECT
        Transaction_ID,
        FIRST_VALUE(Transaction_Date)
        OVER (PARTITION BY grp ORDER BY Transaction_ID) AS filled_date
    FROM date_groups
)

UPDATE dirty_cafe_sales d
JOIN filled_dates f
ON d.Transaction_ID = f.Transaction_ID
SET d.Transaction_Date = f.filled_date
WHERE d.Transaction_Date IS NULL;



-- =====================================================
-- 7. VALIDATE CALCULATIONS
-- =====================================================

SELECT
Transaction_ID,
Price_Per_Unit,
Quantity,
Total_Spent,
Price_Per_Unit * Quantity AS expected_total
FROM dirty_cafe_sales
WHERE Total_Spent <> Price_Per_Unit * Quantity;



-- =====================================================
-- 8. FIX DATA TYPES
-- =====================================================

ALTER TABLE dirty_cafe_sales
MODIFY COLUMN Transaction_Date DATE;

ALTER TABLE dirty_cafe_sales
MODIFY COLUMN Total_Spent DOUBLE;



-- =====================================================
-- 9. DATA QUALITY CHECKS
-- =====================================================

SELECT
COUNT(*) AS total_rows,

SUM(CASE WHEN Transaction_Date IS NULL THEN 1 ELSE 0 END)
AS missing_dates,

SUM(CASE WHEN Total_Spent IS NULL THEN 1 ELSE 0 END)
AS missing_total_spent,

SUM(CASE WHEN Item IS NULL THEN 1 ELSE 0 END)
AS missing_items,

SUM(CASE WHEN Payment_Method IS NULL THEN 1 ELSE 0 END)
AS missing_payment_methods,

SUM(CASE WHEN Location IS NULL THEN 1 ELSE 0 END)
AS missing_locations

FROM dirty_cafe_sales;



-- =====================================================
-- 10. DATA PROFILING
-- =====================================================

SELECT
COUNT(*) AS total_transactions,
COUNT(DISTINCT Item) AS unique_items,
COUNT(DISTINCT Payment_Method) AS payment_methods,
COUNT(DISTINCT Location) AS store_locations,
ROUND(AVG(Total_Spent),2) AS avg_transaction_value,
MAX(Total_Spent) AS highest_transaction,
MIN(Total_Spent) AS lowest_transaction
FROM dirty_cafe_sales;



-- =====================================================
-- 11. CREATE FINAL CLEAN DATASET
-- =====================================================

CREATE TABLE cafe_sales_clean AS
SELECT *
FROM dirty_cafe_sales;



-- =====================================================
-- FINAL CHECK
-- =====================================================

SELECT *
FROM cafe_sales_clean
LIMIT 50;
