SELECT
COUNT(*) AS total_transactions,
COUNT(DISTINCT Item) AS unique_items,
COUNT(DISTINCT Payment_Method) AS payment_methods,
COUNT(DISTINCT Location) AS store_locations,
ROUND(AVG(Total_Spent),2) AS avg_transaction_value,
MAX(Total_Spent) AS highest_transaction,
MIN(Total_Spent) AS lowest_transaction
FROM dirty_cafe_sales;