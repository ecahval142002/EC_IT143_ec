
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


--Comparing Ad hoc query and scalar function
--Gives separated results
SELECT
	LEFT(w.ContactName, CHARINDEX(' ', w.ContactName + ' ') - 1) AS AdHoc
FROM t_w3_schools_customers AS w
ORDER BY 1;

SELECT 
	dbo.FirstName(w.ContactName) AS ScalarFunction
FROM t_w3_schools_customers AS w;