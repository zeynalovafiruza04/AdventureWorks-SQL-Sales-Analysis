
USE AdventureWorks2022;
GO

SELECT
    COALESCE(st.Name, 'Unknown') AS TerritoryName,
    sm.Name AS ShipMethod,
    COUNT(h.SalesOrderID) AS OrdersCount,
    ROUND(AVG(DATEDIFF(DAY, h.OrderDate, h.ShipDate)), 2) AS AvgDaysToShip,
    SUM(CASE WHEN h.ShipDate > h.DueDate THEN 1 ELSE 0 END) AS LateShipments,
    ROUND(SUM(h.SubTotal), 2) AS TotalSubTotal
FROM Sales.SalesOrderHeader AS h
LEFT JOIN Sales.SalesTerritory AS st
    ON h.TerritoryID = st.TerritoryID
LEFT JOIN Purchasing.ShipMethod AS sm
    ON h.ShipMethodID = sm.ShipMethodID
WHERE h.ShipDate IS NOT NULL
GROUP BY
    COALESCE(st.Name, 'Unknown'),
    sm.Name
ORDER BY TotalSubTotal DESC;
