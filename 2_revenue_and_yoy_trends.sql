
USE AdventureWorks2022;
GO

WITH MonthlySales AS (
    SELECT
        YEAR(OrderDate) AS SalesYear,
        MONTH(OrderDate) AS SalesMonth,
        DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS MonthStart,
        SUM(SubTotal) AS MonthlyRevenue,
        COUNT(SalesOrderID) AS OrderCount
    FROM Sales.SalesOrderHeader
    GROUP BY
        YEAR(OrderDate),
        MONTH(OrderDate),
        DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)
)
SELECT
    MonthStart,
    MonthlyRevenue,
    OrderCount,
    SUM(MonthlyRevenue) OVER (ORDER BY MonthStart) AS CumulativeRevenue,
    LAG(MonthlyRevenue, 12) OVER (ORDER BY MonthStart) AS PrevYearSameMonthRevenue,
    ROUND(
        (MonthlyRevenue - LAG(MonthlyRevenue, 12) OVER (ORDER BY MonthStart))
        * 100.0
        / NULLIF(LAG(MonthlyRevenue, 12) OVER (ORDER BY MonthStart), 0),
        2
    ) AS YoY_Growth_Pct
FROM MonthlySales
ORDER BY MonthStart;