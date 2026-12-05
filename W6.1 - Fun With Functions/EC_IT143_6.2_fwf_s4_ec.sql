--Q1 How Can I obtain the firstname of a customer from the same column?
--A1 Using a scalar function to obtain a part of the value
--Source: https://stackoverflow.com/questions/54097253/using-left-and-char-index-is-returning-an-invalid-parameter
SELECT
	LEFT(w.ContactName, CHARINDEX(' ', w.ContactName + ' ') - 1) AS FirstName
FROM t_w3_schools_customers AS w
ORDER BY 1;

