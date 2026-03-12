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