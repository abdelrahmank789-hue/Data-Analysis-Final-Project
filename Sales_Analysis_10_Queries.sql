/*
SALES ANALYSIS - FINAL PROJECT
1) Import Sales Dataset.csv into SQL Server as dbo.Sales.
2) Run each numbered query separately.
3) CleanSales excludes incomplete rows and converts numeric/date fields.
4) Analysis is row-level; Order ID repeats in the source, so do not deduplicate by Order ID.
*/

-- =====================================================
-- 1. Sales and profit by category
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 1: Sales and profit by category
SELECT Category, SUM(Amount) AS TotalSales, SUM(Profit) AS TotalProfit
FROM CleanSales GROUP BY Category ORDER BY TotalSales DESC;

-- =====================================================
-- 2. Monthly sales trend
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 2: Monthly sales trend
SELECT CONVERT(char(7), OrderDate, 120) AS [Year-Month], SUM(Amount) AS TotalSales
FROM CleanSales WHERE OrderDate IS NOT NULL
GROUP BY CONVERT(char(7), OrderDate, 120)
ORDER BY [Year-Month];

-- =====================================================
-- 3. Top 10 sub-categories by sales
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 3: Top 10 sub-categories by sales
SELECT TOP (10) [Sub-Category], SUM(Amount) AS TotalSales
FROM CleanSales GROUP BY [Sub-Category] ORDER BY TotalSales DESC;

-- =====================================================
-- 4. Sales by state
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 4: Sales by state
SELECT State, SUM(Amount) AS TotalSales
FROM CleanSales GROUP BY State ORDER BY TotalSales DESC;

-- =====================================================
-- 5. Payment mode mix
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 5: Payment mode mix by sales value
SELECT PaymentMode, SUM(Amount) AS TotalSales
FROM CleanSales GROUP BY PaymentMode ORDER BY TotalSales DESC;

-- =====================================================
-- 6. Top 10 customers by sales
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 6: Top 10 customers by sales
SELECT TOP (10) CustomerName, SUM(Amount) AS TotalSales
FROM CleanSales GROUP BY CustomerName ORDER BY TotalSales DESC;

-- =====================================================
-- 7. Profit margin by category
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 7: Profit margin by category
SELECT Category, SUM(Amount) AS TotalSales, SUM(Profit) AS TotalProfit,
       CAST(100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0) AS decimal(10,2)) AS ProfitMarginPct
FROM CleanSales GROUP BY Category ORDER BY ProfitMarginPct DESC;

-- =====================================================
-- 8. Quantity sold by category
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 8: Quantity sold by category
SELECT Category, SUM(Quantity) AS TotalQuantity
FROM CleanSales GROUP BY Category ORDER BY TotalQuantity DESC;

-- =====================================================
-- 9. Top 10 cities by sales
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 9: Top 10 cities by sales
SELECT TOP (10) City, SUM(Amount) AS TotalSales
FROM CleanSales GROUP BY City ORDER BY TotalSales DESC;

-- =====================================================
-- 10. Monthly profit trend
-- =====================================================
WITH CleanSales AS (
    SELECT
        [Order ID],
        TRY_CONVERT(decimal(18,2), [Amount]) AS Amount,
        TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
        TRY_CONVERT(int, [Quantity]) AS Quantity,
        [Category], [Sub-Category], [PaymentMode],
        COALESCE(TRY_CONVERT(date, [Order Date], 101),
                 TRY_CONVERT(date, [Order Date])) AS OrderDate,
        [CustomerName], [State], [City]
    FROM dbo.Sales
    WHERE [Order ID] IS NOT NULL
      AND [Amount] IS NOT NULL AND [Profit] IS NOT NULL
      AND [Quantity] IS NOT NULL AND [Category] IS NOT NULL
      AND [Sub-Category] IS NOT NULL AND [PaymentMode] IS NOT NULL
      AND [Order Date] IS NOT NULL AND [CustomerName] IS NOT NULL
      AND [State] IS NOT NULL AND [City] IS NOT NULL
)
-- Objective 10: Monthly profit trend
SELECT CONVERT(char(7), OrderDate, 120) AS [Year-Month], SUM(Profit) AS TotalProfit
FROM CleanSales WHERE OrderDate IS NOT NULL
GROUP BY CONVERT(char(7), OrderDate, 120)
ORDER BY [Year-Month];