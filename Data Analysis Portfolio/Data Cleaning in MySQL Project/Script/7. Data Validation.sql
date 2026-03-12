SELECT
Transaction_ID,
Price_Per_Unit,
Quantity,
Total_Spent,
Price_Per_Unit * Quantity AS expected_total
FROM dirty_cafe_sales
WHERE Total_Spent <> Price_Per_Unit * Quantity;