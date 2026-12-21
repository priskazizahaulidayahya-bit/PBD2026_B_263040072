SELECT 
	Emp.BusinessEntityID AS EmployeeID, 
	Emp.FullName AS EmployeeName,
	Mgr.BusinessEntityID AS ManagerID,
	Mgr.FullName AS ManagerName
FROM HumanResources.EmployeeDemo AS Emp
LEFT JOIN HumanResources.EmployeeDemo AS Mgr 
	ON Emp.ManagerID = Mgr.EmployeeID;

SELECT * FROM HumanResources.EmployeeDemo;
 
SELECT 
	Emp.BusinessEntityID AS EmployeeID, 
	Mgr.BusinessEntityID AS ManagerID 
FROM HumanResources.EmployeeDemo AS Emp
LEFT JOIN HumanResources.EmployeeDemo AS Mgr 
	ON Emp.ManagerID = Mgr.EmployeeID;

	go 

 

SELECT * FROM Sales.SalesOrderDetail


SELECT
 p.Name,
 od.OrderQty,
 c.Category
FROM Sales.SalesOrderDetail AS od
JOIN Production.Product AS p ON od.ProductID = p.ProductID
JOIN (VALUES (1, 10, 'Small'), (11, 100, 'Large')) AS c(MinQ, MaxQ,
Category)
 ON od.OrderQty BETWEEN c.MinQ AND c.MaxQ
WHERE od.SalesOrderID = 43659; -- Sampel