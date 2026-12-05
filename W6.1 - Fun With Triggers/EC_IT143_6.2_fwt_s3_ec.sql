--Q1: How can I retrieve the last time a record was modified?
--A2: First, we insert a column for the results

/**ALTER TABLE dbo.t_hello_world
	ADD last_modified_date DATETIME DEFAULT GETDATE();

SELECT * FROM dbo.t_hello_world;**/

--The following is making a trigger after making a modification (UPDATE)
--Documentation
--Source1: https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql?view=sql-server-ver16
--Source3:https://stackoverflow.com/questions/28988885/trigger-on-insert-and-update-that-adds-modification-date

