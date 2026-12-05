/***********************************************************************************
******************************
NAME: EC_IT143_Fun_With_Functions
PURPOSE: Familiarization with building functions.
MODIFICATION LOG:
Ver		Date		Author		Description
----- ---------- -----------
-------------------------------------------------------------------------------
1.0		12/03/2026		ECAHUA 1.		Script for EC IT143
RUNTIME:
0m 15s
NOTES:
Purpose of education by experimenting with SQL functions
***********************************************************************************
*******************************/

--Q: How shareholders can have the option to retrieve data for the contacts they have available?
--A: Creating a function using parameters reduce the time writing the same SQL query, the values need to be specified,
-- like the name of the contacts, address and the city,
-- the function can select clients from user specified cities and abbreviations.
-- First start with the basic statement.

CREATE FUNCTION dbo.CustomerContact 
(@Cities VARCHAR (15))
RETURNS TABLE
AS
RETURN (SELECT 
		w.CustomerName,
		w.ContactName,
		w.Address,
		w.City 
	FROM dbo.t_w3_schools_customers AS w
	WHERE w.City = @Cities)
;
--Is not an scalar function
--Gives a similar result as

SELECT 
	w.CustomerName,
	w.ContactName,
	w.Address,
	w.City
FROM dbo.t_w3_schools_customers AS w
WHERE w.City = 'London';