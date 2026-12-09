/*****************************************************************************************************************
NAME:    EC_IT143_W3.4_ec
PURPOSE: Solution to answers involving using SQL queries in a database

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/14/2026   ECAHUA       1. Built this script for EC IT143 Assignment


RUNTIME: 
0m 8s

NOTES: 
This script constains the needed queries that are used as answers for the following questions.
Technical limitations made some of the questions to be answered with more than one query.
Source 1: https://learn.microsoft.com/en-us/sql/t-sql/language-reference?view=sql-server-ver17
Source 2: https://datalemur.com/sql-tutorial
Source 3: https://stackoverflow.com/questions/4849652/find-all-tables-containing-column-with-specified-name
 
******************************************************************************************************************/

-- Q1: Which is the greater price in the table Production.Product? - Lucia Cahua
-- A1: To find the answer, SELECT TOP was used, the answer is 2171.29 which is the product Road-150 Red, 62

SELECT TOP 1 Name, 
	StandardCost 
	FROM Production.Product
ORDER BY 
	StandardCost DESC;

-- Q2: Which products have a standard cost greater than $2,000? - Brendon Wasi
-- A2: Using a WHERE statement, the products listed are Road-150 Red

SELECT Name, 
	StandardCost 
	FROM Production.Product
WHERE 
	StandardCost >2000;

-- Q3: The employees we need to contact are listed on the Person.Person table as PersonType IN. 
--How can you retrieve that data from that table and from the Person.Phone table? - Lucia Cahua
-- A3: Using a LEFT JOIN statement selecting only the needed columns of both tables brings the results.

SELECT p.BusinessEntityID,
	p.PersonType,
	p.FirstName, 
	p.LastName,
	pp.PhoneNumber
FROM Person.Person p
LEFT JOIN Person.PersonPhone pp
	ON pp.BusinessEntityID = p.BusinessEntityID 
WHERE p.PersonType='IN';

-- Q4: I want to understand our customer ordering patterns. Which ten customers placed the highest number of orders in 2012? 
--Include their names and total order counts - Brendon Wasi
-- A4: Using COUNT and JOIN statements with their corresponding GROUP and ORDER, you select the desired columns for both tables, join them and select only the necessa.

SELECT TOP 10 
	pe.FirstName,
	pe.LastName,
	pe.BusinessEntityID,
	COUNT(so.CustomerID) AS TotalOrders
FROM Person.Person AS pe
LEFT JOIN Sales.SalesOrderHeader AS so
	ON so.CustomerID = pe.BusinessEntityID
GROUP BY 
	pe.BusinessEntityID,
	pe.FirstName,
	pe.LastName
ORDER BY TotalOrders DESC;

-- Q5: We are reviewing regional purchasing trends for touring bicycles. 
--During the second quarter of 2013, which territory regions recorded the highest total online order quantities for touring bikes? 
--Please list the territory names, total bikes sold, and the cumulative line item revenue for each. - Spencer Shipley
-- A5: It can be assessed, but the best option is doing using different queries, since some of the needed tables have unrelated columns or might cancel out in the same query.

SELECT
	st.TerritoryID,
	st.Name AS Territory,
	COUNT(pm.ProductModelID) AS Product,
	COUNT(pm.Name) AS ModelName,
	so.OrderDate
FROM Sales.SalesTerritory AS st
LEFT JOIN Production.ProductModel AS pm
	ON pm.ProductModelID = st.TerritoryID
LEFT JOIN Sales.SalesOrderHeader AS so
	ON so.TerritoryID = st.TerritoryID
WHERE so.OrderDate BETWEEN 2013-04-01 AND 2013-06-30 AND pm.ProductModelID = 34 OR pm.ProductModelID =35 OR pm.ProductModelID = 36
GROUP BY 
	st.TerritoryID,
	st.Name,
	pm.ProductModelID,
	pm.Name,
	so.OrderDate
ORDER BY pm.ProductModelID DESC;

-- Q6: The production department is reviewing inventory planning. 
-- Create a report showing products with low inventory levels and compare them to sales demand. 
-- Include product names, available quantities, units sold, and potential inventory shortages. - Chengetai Matika
-- A6: First Querie list the products with low inventory in ascending order, cutting off null values. To perform a comparation
-- Join purchases table to the query using COUNT to find the amount of times this product was ordered.

SELECT
	pr.ProductID,
	pr.Name AS ProductName,
	pv.Quantity,
	COUNT(ss.ProductID) AS SalesDemand
FROM Production.Product AS pr
LEFT JOIN Production.ProductInventory AS pv
	ON pv.ProductID = pr.ProductID
LEFT JOIN Sales.SalesOrderDetail AS ss
	ON pv.ProductID = ss.ProductID
WHERE pv.Quantity IS NOT NULL
GROUP BY pr.ProductID,
	pr.Name,
	pv.Quantity,
	ss.ProductID
ORDER BY pv.Quantity ASC;

-- Q7: Which AdventureWorks tables contain a column named ProductID? Return the schema name and table name for each match. - David Ebedot
-- A7: It requires querying system level schemas in order to call all tables containing a column in common and their schemas.

SELECT
	s.name AS SchemaName,
	t.name AS TableName,
	c.name AS ColumnName
FROM sys.schemas AS s
JOIN sys.tables AS t
	ON s.schema_id = t.schema_id
JOIN sys.columns AS c
	ON t.object_id = c.object_id
WHERE c.name = 'ProductID'
ORDER BY s.name ASC;

-- Q8: Can you list each table or view in the HumanResources schema and show how many columns each one has? - Spencer Abinadi Ortiz 
-- A8: Counting on the system level schemas, you can retrieve the amount of columns using COUNT. Views need a separate query
-- because views are not specific to one table.

SELECT
	ss.name AS SchemaName,
	t.name AS TableName,
	COUNT(c.object_id) AS NumberOfColumns
FROM sys.schemas AS ss
LEFT JOIN sys.tables AS t 
	ON ss.schema_id = t.schema_id
LEFT JOIN sys.columns AS c
	ON t.object_id = c.object_id
WHERE ss.name = 'HumanResources'
GROUP BY ss.name,
	t.name,
	c.object_id;

SELECT 
	COUNT(schema_id) AS NumberOfViews
FROM sys.views
WHERE schema_id = 5;