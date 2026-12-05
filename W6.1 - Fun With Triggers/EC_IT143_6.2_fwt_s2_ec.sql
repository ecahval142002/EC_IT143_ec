--Q1: How can I retrieve the last time a record was modified?
--A2: First, we insert a column for the results

ALTER TABLE dbo.t_hello_world
	ADD last_modified_date DATETIME DEFAULT GETDATE();

SELECT * FROM dbo.t_hello_world;