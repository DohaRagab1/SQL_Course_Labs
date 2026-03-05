--Q1
select SalesOrderID, ShipDate
from Sales.SalesOrderHeader
where OrderDate >= '7/8/2002' and OrderDate <= '7/29/2014'

--Q2
select ProductID, Name
from Production.Product
where StandardCost<110

--Q3
select ProductID, Name
from Production.Product
where Weight is null

--Q4
select *
from Production.Product
where Color in ('Silver', 'Black', 'Red')

--Q5
select *
from Production.Product
where Name like 'B%'

--Q6
UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3

select *
from Production.ProductDescription
where Description like '%[_]%'

--Q7
select sum(TotalDue)
from Sales.SalesOrderHeader
where OrderDate >= '7/1/2002' and OrderDate <= '7/31/2014'
group by OrderDate

--Q8
select distinct HireDate
from HumanResources.Employee

--Q9
select avg(ListPrice)
from Production.Product
where ListPrice in (
select distinct ListPrice
from Production.Product)

--Q10
select 'The ' + Name+' is only! '+ convert(varchar, ListPrice)
from Production.Product
where ListPrice between 100 and 120
order by ListPrice

--Q11
--a
select rowguid, Name, SalesPersonID, Demographics into store_Archive
from Sales.Store

select * from store_Archive

--b
select rowguid, Name, SalesPersonID, Demographics into store_Archive2
from Sales.Store
where 1=2

select * from store_Archive2

--Q12

select getdate()
select convert(date,getdate())
select convert(datetime,getdate())
select convert(datetime2,getdate())


select FORMAT(getdate(), 'dd.mm.yyyy') union
select FORMAT(getdate(), 'mm/dd/yyyy') union
select FORMAT(getdate(), 'yyyy-mm-dd hh:mi:ss') union
select FORMAT(getdate(), 'mon dd yyyy hh:miAM/PM')