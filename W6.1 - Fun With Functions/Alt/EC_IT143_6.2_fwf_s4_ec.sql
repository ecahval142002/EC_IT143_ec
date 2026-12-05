--Q: How shareholders can have the option to retrieve data for the contacts they have available?
--A: Creating a function using parameters reduce the time writing the same SQL query, the values need to be specified,
-- like the name of the contacts, address and the city,
-- the function can select clients from user specified cities and abbreviations.
-- First start with the basic statement.



CREATE FUNCTION dbo.CustomerContact 
(@Cities VARCHAR (15))
RETURNS VARCHAR (15)
AS
BEGIN
DECLARE @CustomerCity VARCHAR (15)
SET @CustomerCity = (SELECT 
		w.CustomerName,
		w.ContactName,
		w.Address,
		w.City 
	FROM dbo.t_w3_schools_customers AS w
	WHERE w.City = @CustomerCity)
	RETURN @CustomerCity
END;