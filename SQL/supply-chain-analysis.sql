USE SupplyChainAnalysis;

SELECT DB_NAME() AS CurrentDatabase;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'supply_chain_cleaned';

SELECT TOP 10 *
FROM dbo.supply_chain_cleaned;

SELECT COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'supply_chain_cleaned'
AND (
    COLUMN_NAME LIKE '%Sales%'
    OR COLUMN_NAME LIKE '%Profit%'
);

SELECT
    SUM(Sales) AS Total_Sales,
    AVG(Sales) AS Average_Sales,
    MAX(Sales) AS Highest_Sales,
    MIN(Sales) AS Lowest_Sales
FROM dbo.supply_chain_cleaned;

SELECT
    Category_Name,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Category_Name
ORDER BY Total_Sales DESC;

SELECT
    Order_Region,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Order_Region
ORDER BY Total_Sales DESC;

SELECT 
    Customer_Segment,
    SUM(Sales) AS Total_Sales 
FROM dbo.supply_chain_cleaned
GROUP BY Customer_Segment
ORDER BY Total_Sales DESC;

SELECT
    Market,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Market
ORDER BY Total_Sales DESC;

SELECT TOP 10
    Order_Country,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Order_Country
ORDER BY Total_Sales DESC;

SELECT
    Delivery_Status,
    COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned
GROUP BY Delivery_Status
ORDER BY Total_Records DESC;

SELECT
    Shipping_Mode,
    COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned
GROUP BY Shipping_Mode
ORDER BY Total_Records DESC;

SELECT
    Late_delivery_risk,
    COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned
GROUP BY Late_delivery_risk
ORDER BY Late_delivery_risk DESC;

SELECT
    Order_Status,
    COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned
GROUP BY Order_Status
ORDER BY Total_Records DESC;

SELECT
    AVG(CAST(Days_for_shipping_real AS FLOAT)) AS Avg_Actual_Shipping_Days,
    AVG(CAST(Days_for_shipment_scheduled AS FLOAT)) AS Avg_Scheduled_Shipping_Days
FROM dbo.supply_chain_cleaned;

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

SELECT
    YEAR(Order_Date_DateOrders) AS Sales_Year,
    MONTH(Order_Date_DateOrders) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY
    YEAR(Order_Date_DateOrders),
    MONTH(Order_Date_DateOrders)
ORDER BY
    Sales_Year,
    Sales_Month;


SELECT
    YEAR(Order_Date_DateOrders) AS Sales_Year,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY YEAR(Order_Date_DateOrders)
ORDER BY Sales_Year;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'supply_chain_cleaned'
AND (
    COLUMN_NAME LIKE '%Profit%'
    OR COLUMN_NAME LIKE '%Benefit%'
    OR COLUMN_NAME LIKE '%Sales%'
);

SELECT
    SUM(Sales) AS Total_Sales,
    AVG(Sales) AS Average_Sales,
    AVG(Order_Profit_Per_Order) AS Average_Order_Profit,
    AVG(Benefit_per_order) AS Average_Benefit_Per_Order
FROM dbo.supply_chain_cleaned;

SELECT
    Category_Name,
    AVG(Order_Item_Profit_Ratio) AS Average_Profit_Ratio,
    SUM(Sales) AS Total_Sales
FROM dbo.supply_chain_cleaned
GROUP BY Category_Name
ORDER BY Average_Profit_Ratio DESC;

SELECT
    Market,
    SUM(Sales) AS Total_Sales,
    AVG(Order_Item_Profit_Ratio) AS Average_Profit_Ratio
FROM dbo.supply_chain_cleaned
GROUP BY Market
ORDER BY Total_Sales DESC;

SELECT
    CASE
        WHEN Days_for_shipping_real < Days_for_shipment_scheduled
            THEN 'Early Delivery'
        WHEN Days_for_shipping_real = Days_for_shipment_scheduled
            THEN 'On-Time Delivery'
        ELSE 'Late Delivery'
    END AS Delivery_Performance,
    COUNT(*) AS Total_Records
FROM dbo.supply_chain_cleaned
GROUP BY
    CASE
        WHEN Days_for_shipping_real < Days_for_shipment_scheduled
            THEN 'Early Delivery'
        WHEN Days_for_shipping_real = Days_for_shipment_scheduled
            THEN 'On-Time Delivery'
        ELSE 'Late Delivery'
    END
ORDER BY Total_Records DESC;