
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

--Building the scalar function
CREATE FUNCTION dbo.FirstName (@RequiredName VARCHAR(20))
RETURNS VARCHAR (20)
AS

	BEGIN

		DECLARE @Result VARCHAR(20);

		SET @Result = LEFT(@RequiredName, CHARINDEX(' ', @RequiredName + ' ') - 1);
		
		RETURN @Result
	END;
GO