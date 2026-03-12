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