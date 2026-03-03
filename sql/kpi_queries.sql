-- ============================================================
-- SUPPLY CHAIN KPI QUERIES
-- ============================================================

-- Q1: On-Time Delivery Rate by Region
SELECT 
    `Order Region`,
    COUNT(*) AS Total_Orders,
    SUM(`Is_Late_Delivery`) AS Late_Orders,
    ROUND(100.0 * (1 - AVG(`Is_Late_Delivery`)), 2) AS OTD_Rate_Pct
FROM supply_chain
GROUP BY `Order Region`
ORDER BY OTD_Rate_Pct ASC;

-- Q2: Top 10 Loss Making Products
SELECT 
    `Product Name`,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(AVG(`Profit_Margin_Pct`), 2) AS Avg_Margin_Pct
FROM supply_chain
WHERE `Is_Loss` = 1
GROUP BY `Product Name`
ORDER BY Total_Profit ASC
LIMIT 10;

-- Q3: Monthly Revenue Trend
SELECT 
    Order_YearMonth,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(`Sales per customer`), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(AVG(`Profit_Margin_Pct`), 2) AS Avg_Margin_Pct
FROM supply_chain
GROUP BY Order_YearMonth
ORDER BY Order_YearMonth ASC;

-- Q4: Shipping Mode Performance
SELECT 
    `Shipping Mode`,
    COUNT(*) AS Total_Orders,
    ROUND(100.0 * (1 - AVG(`Is_Late_Delivery`)), 2) AS OTD_Rate_Pct,
    ROUND(AVG(`Delivery_Delay_Days`), 2) AS Avg_Delay_Days,
    ROUND(SUM(`Sales per customer`), 2) AS Total_Revenue
FROM supply_chain
GROUP BY `Shipping Mode`
ORDER BY OTD_Rate_Pct DESC;

-- Q5: Profit Leakage by Category
SELECT 
    `Category Name`,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(AVG(`Profit_Margin_Pct`), 2) AS Avg_Margin_Pct,
    SUM(`Is_Loss`) AS Loss_Orders,
    ROUND(100.0 * SUM(`Is_Loss`) / COUNT(*), 2) AS Loss_Order_Pct
FROM supply_chain
GROUP BY `Category Name`
ORDER BY Total_Profit ASC
LIMIT 10;

-- Q6: Discount Impact on Profitability
SELECT 
    CASE 
        WHEN `Order Item Discount Rate` = 0 THEN 'No Discount'
        WHEN `Order Item Discount Rate` <= 0.1 THEN 'Low (0-10%)'
        WHEN `Order Item Discount Rate` <= 0.2 THEN 'Medium (10-20%)'
        ELSE 'High (20%+)'
    END AS Discount_Band,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(`Profit_Margin_Pct`), 2) AS Avg_Margin_Pct,
    SUM(`Is_Loss`) AS Loss_Orders,
    ROUND(100.0 * SUM(`Is_Loss`) / COUNT(*), 2) AS Loss_Order_Pct
FROM supply_chain
GROUP BY Discount_Band
ORDER BY Avg_Margin_Pct DESC;
