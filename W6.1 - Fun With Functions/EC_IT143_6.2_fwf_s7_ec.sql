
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
--A1 Using a scalar function to obtain a part of the value.


--Testing using common table expression
WITH table_FirstName
	AS (SELECT w.ContactName,
		LEFT(w.ContactName, CHARINDEX(' ', w.ContactName + ' ') - 1) AS FirstName1,
		dbo.FirstName(w.ContactName) AS FirstName2
FROM t_w3_schools_customers AS w)

SELECT table_FirstName.* 
	FROM table_FirstName
WHERE table_FirstName.FirstName1 <> FirstName2
--Must return 0. It means both statements are correct and match results