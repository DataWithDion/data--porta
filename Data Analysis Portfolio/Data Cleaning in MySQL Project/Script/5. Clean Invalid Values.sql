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