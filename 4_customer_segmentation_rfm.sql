
USE AdventureWorks2022;
GO

WITH CustomerStats AS (
    SELECT
        CustomerID,
        COUNT(SalesOrderID) AS FrequencyOrders,
        MAX(CAST(OrderDate AS DATE)) AS LastOrderDate,
        SUM(SubTotal) AS MonetaryRevenue
    FROM Sales.SalesOrderHeader
    GROUP BY CustomerID
),
Segmented AS (
    SELECT
        CustomerID,
        FrequencyOrders,
        LastOrderDate,
        ROUND(MonetaryRevenue, 2) AS MonetaryRevenue,
        NTILE(4) OVER (ORDER BY MonetaryRevenue DESC) AS RevenueQuartile,
        CASE
            WHEN FrequencyOrders >= 5 THEN 'VIP / Loyal'
            WHEN FrequencyOrders BETWEEN 2 AND 4 THEN 'Repeat'
            ELSE 'One-Time'
        END AS Segment
    FROM CustomerStats
)
SELECT
    Segment,
    COUNT(*) AS CustomerCount,
    ROUND(SUM(MonetaryRevenue), 2) AS TotalSegmentRevenue,
    ROUND(AVG(MonetaryRevenue), 2) AS AvgRevenuePerCustomer
FROM Segmented
GROUP BY Segment
ORDER BY TotalSegmentRevenue DESC;