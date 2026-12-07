-- 1. Overall Business KPIs
SELECT 
    COUNT(DISTINCT `Transaction ID`) AS Total_Orders,
    SUM(`Total Amount`) AS Total_Revenue,
    ROUND(AVG(`Total Amount`), 2) AS Avg_Order_Value
FROM retail_sales;

-- 2. Revenue & Order Share by Product Category
SELECT 
    `Product Category`,
    COUNT(*) AS Total_Orders,
    SUM(`Total Amount`) AS Total_Revenue,
    ROUND(SUM(`Total Amount`) * 100.0 / (SELECT SUM(`Total Amount`) FROM retail_sales), 2) AS Revenue_Share_Pct
FROM retail_sales
GROUP BY `Product Category`
ORDER BY Total_Revenue DESC;

-- 3. Top Spending Age Group by Gender (Window Function)
WITH AgeGenderSales AS (
    SELECT 
        Gender,
        `Age Group`,
        SUM(`Total Amount`) AS Total_Revenue
    FROM retail_sales
    GROUP BY Gender, `Age Group`
)
SELECT 
    Gender,
    `Age Group`,
    Total_Revenue,
    RANK() OVER (PARTITION BY Gender ORDER BY Total_Revenue DESC) AS Sales_Rank
FROM AgeGenderSales;

-- 4. Monthly Revenue Trend
SELECT 
    Month,
    SUM(`Total Amount`) AS Monthly_Revenue
FROM retail_sales
GROUP BY Month
ORDER BY Monthly_Revenue DESC;