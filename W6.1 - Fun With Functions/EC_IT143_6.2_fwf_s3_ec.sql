--Q1 How Can I obtain the firstname of a customer from the same column?
--A1 Using a scalar function to obtain a part of the value

SELECT
	LEFT(w.CustomerName, CHARINDEX(' ', w.CustomerName + ' ') - 1) AS FirstName
FROM t_w3_schools_customers AS w
;
