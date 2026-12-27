
USE AdventureWorks2022;
GO

WITH ProductRevenue AS (
    SELECT
        COALESCE(pc.Name, 'Uncategorized') AS CategoryName,
        p.ProductID,
        p.Name AS ProductName,
        SUM(d.OrderQty) AS UnitsSold,
        SUM(d.LineTotal) AS Revenue
    FROM Sales.SalesOrderDetail AS d
    INNER JOIN Production.Product AS p
        ON d.ProductID = p.ProductID
    LEFT JOIN Production.ProductSubcategory AS ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
    LEFT JOIN Production.ProductCategory AS pc
        ON ps.ProductCategoryID = pc.ProductCategoryID
    GROUP BY
        COALESCE(pc.Name, 'Uncategorized'),
        p.ProductID,
        p.Name
),
RankedProducts AS (
    SELECT
        *,
        SUM(Revenue) OVER (PARTITION BY CategoryName) AS CategoryRevenue,
        DENSE_RANK() OVER (PARTITION BY CategoryName ORDER BY Revenue DESC) AS RankInCategory
    FROM ProductRevenue
)
SELECT
    CategoryName,
    ProductName,
    UnitsSold,
    ROUND(Revenue, 2) AS Revenue,
    ROUND(Revenue * 100.0 / NULLIF(CategoryRevenue, 0), 2) AS ShareOfCategoryPct,
    RankInCategory
FROM RankedProducts
WHERE RankInCategory <= 3
ORDER BY CategoryRevenue DESC, RankInCategory ASC;