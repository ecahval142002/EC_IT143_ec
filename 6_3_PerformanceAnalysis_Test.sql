/******************************************************************
*******************************************************************
***************** Week 6.3 Performance Analysis *******************
*******************************************************************
******************************************************************/

-- Q1
-- Poorly performing SQL Query

SELECT pa.* 
FROM Person.Address AS pa
WHERE pa.City ='New York';

--Estimated Subtree cost: 0,193286

-- Missing Index recommendation (My SQL Server is in spanish :[ )
/*
Faltan detalles del índice de SQLQuery1.sql - localhost.AdventureWorks2025 (DESKTOP-URAT2L5\Fanny Valverde (59))
El procesador de consultas estima que la implementación del siguiente índice podría mejorar el costo de la consulta en un 89.952%.
*/

USE [AdventureWorks2025]
GO
CREATE NONCLUSTERED INDEX Person_Index
ON [Person].[Address] ([City])

GO

--New Estimated Subtree cost: 0,0067417


-- Q2
-- Non-indexed query

SELECT pe.*
FROM Person.Person AS pe
WHERE pe.FirstName = 'Daniel';

-- Estimated Subtree cost: 0,180431

--Missing Index recommendation

/*
Faltan detalles del índice de 6_3_PerformanceAnalysis_Test.sql - localhost.AdventureWorks2025 (DESKTOP-URAT2L5\Fanny Valverde (59))
El procesador de consultas estima que la implementación del siguiente índice podría mejorar el costo de la consulta en un 85.5413%.
*/

USE [AdventureWorks2025]
GO
CREATE NONCLUSTERED INDEX Person_FirstName
ON [Person].[Person] ([FirstName])

GO

--New Estimated Subtree cost: 


--Q3:
--First query

SELECT ph.* 
FROM Purchasing.PurchaseOrderHeader AS ph
WHERE ph.ShipMethodID = 5;

--Estimated Subtree cost: 0,0384668

--Missing Index suggestion:

/*
Faltan detalles del índice de 6_3_PerformanceAnalysis_Test.sql - localhost.AdventureWorks2025 (DESKTOP-URAT2L5\Fanny Valverde (59))
El procesador de consultas estima que la implementación del siguiente índice podría mejorar el costo de la consulta en un 73.9249%.
*/

USE [AdventureWorks2025]
GO
CREATE NONCLUSTERED INDEX [<Name of Missing Index, sysname,>]
ON [Purchasing].[PurchaseOrderHeader] ([ShipMethodID])
INCLUDE ([RevisionNumber],[Status],[EmployeeID],[VendorID],[OrderDate],[ShipDate],[SubTotal],[TaxAmt],[Freight],[TotalDue],[ModifiedDate])
GO

--New Estimated Subtree cost: 