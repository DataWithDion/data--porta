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