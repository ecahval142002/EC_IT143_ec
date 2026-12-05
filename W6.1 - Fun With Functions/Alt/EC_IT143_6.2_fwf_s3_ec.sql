--Q: How shareholders can have the option to retrieve data for the contacts they have available?
--A: Creating a function using parameters reduce the time writing the same SQL query, the values need to be specified,
-- like the nae of the contacts, address and the city,
-- the function can select clients from user specified cities.
-- First start with the basic statement.

SELECT 
	w.CustomerName,
	w.ContactName,
	w.Address,
	w.City
FROM dbo.t_w3_schools_customers AS w
WHERE w.City = 'London';