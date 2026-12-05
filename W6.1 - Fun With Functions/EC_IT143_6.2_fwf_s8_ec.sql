
/***********************************************************************************
******************************
NAME: EC_IT143_FunWithFunctions
PURPOSE: Learning to create and use scalar function
MODIFICATION LOG:
Ver Date Author Description
----- ---------- -----------
-------------------------------------------------------------------------------
1.0 12/04/2026 ECAHUA 1. Script for IT143
RUNTIME:
0m 5s
NOTES:
Source: https://stackoverflow.com/questions/54097253/using-left-and-char-index-is-returning-an-invalid-parameter
Must replace mentions of the column and table and replace them with stablished parameters from the funcition
***********************************************************************************
*******************************/

--Q1 How Can I obtain the firstname of a customer from the same column?
--A1 Using a scalar function to obtain a part of the value

--Result of the process

SELECT
	w.CustomerName,
	w.ContactName,
	dbo.FirstName(w.ContactName) AS FirstName,
	w.Address,
	w.City,
	w.Country
FROM t_w3_schools_customers AS w;

--Now, how can I obtain the last name of a customer from that same column?
--Repeating the process but with a twist

--Ad hoc query for last name

SELECT w.ContactName,
       SUBSTRING(w.ContactName,CHARINDEX(' ',w.ContactName + ' ')+1) AS LastName -- number is now possitive
FROM t_w3_schools_customers AS w;

--How it translates into function (Select first before executing)

CREATE FUNCTION dbo.LastName (@LastName VARCHAR(20))
RETURNS VARCHAR(20)
AS
	BEGIN
		DECLARE @Result VARCHAR(20);

		SET @Result =SUBSTRING(@LastName,CHARINDEX(' ',@LastName + ' ')+1);
		
		RETURN @Result
	END;
GO

--Checking 0 results

WITH table_LastName
	AS (SELECT w.ContactName,
		SUBSTRING(w.ContactName,CHARINDEX(' ',w.ContactName + ' ')+1) AS LastName1,
		dbo.LastName(w.ContactName) AS LastName2
FROM t_w3_schools_customers AS w)

SELECT table_LastName.* 
	FROM table_LastName
WHERE table_LastName.LastName1 <> LastName2

--If return 0 results, its correct

--Final result (with both scalar functions)

SELECT
	w.CustomerName,
	w.ContactName,
	dbo.FirstName(w.ContactName) AS FirstName,
	dbo.LastName(w.ContactName) AS LastName,
	w.Address,
	w.City,
	w.Country
FROM t_w3_schools_customers AS w;