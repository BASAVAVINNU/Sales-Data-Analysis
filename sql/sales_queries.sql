
-- ==========================================
-- SALES DATA ANALYSIS PROJECT
-- SQL BUSINESS ANALYSIS
-- ==========================================

-- QUERY 1: TOP 10 CUSTOMERS BY SALES

SELECT
    "Customer ID",
    "Customer Name",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM sales
GROUP BY "Customer ID", "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;


-- QUERY 2: CATEGORY-WISE PROFITABILITY

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin
FROM sales
GROUP BY Category
ORDER BY Total_Profit DESC;


-- QUERY 3: TOP 10 LOSS-MAKING PRODUCTS

SELECT
    "Product Name",
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY "Product Name"
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;


-- QUERY 4: REGIONAL SALES RANKING

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Sales_Rank
FROM sales
GROUP BY Region;


-- QUERY 5: MONTHLY REVENUE USING CTE

WITH MonthlySales AS (
    SELECT
        strftime('%Y', "Order Date") AS Year,
        strftime('%m', "Order Date") AS Month,
        SUM(Sales) AS Revenue
    FROM sales
    GROUP BY
        strftime('%Y', "Order Date"),
        strftime('%m', "Order Date")
)

SELECT
    Year,
    Month,
    ROUND(Revenue, 2) AS Monthly_Revenue
FROM MonthlySales
ORDER BY Year, Month;

