
select count(distinct soh.SalesOrderID) as TotalOrders,
count(distinct soh.CustomerID) as UniqueCustomers,
sum(sod.OrderQty) as TotalUnitsSold,
round(sum(sod.LineTotal),2) as GrossLineRevenue ,
round(sum(soh.TotalDue),2) as TotalDueWithTaxFreight,
round(avg(soh.SubTotal),2) as AvgOrderSubtotal from Sales.SalesOrderHeader as soh
join Sales.SalesOrderDetail as sod
on sod.SalesOrderID=soh.SalesOrderID

select 
sum(case when OrderQty<=0 or UnitPrice<0 then 1 else 0 end) as InvalidDetailRows,
sum(case when TerritoryID is null then 1 else 0 end) as OrdersWithoutTerritory 
from Sales.SalesOrderHeader as soh
join Sales.SalesOrderDetail as sod
on sod.SalesOrderID=soh.SalesOrderID