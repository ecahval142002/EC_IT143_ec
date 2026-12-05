--Q2: How to know who modified the table
--A2: First, insert the required column

ALTER TABLE dbo.t_hello_world
	ADD modified_by VARCHAR(50) DEFAULT SUSER_NAME()

--Now, try the previous queries and look what happened

DELETE FROM dbo.t_hello_world
	WHERE my_message IN ('Hello World', 'Hello World2', 'Hello World3', 'Hello World4')

INSERT INTO dbo.t_hello_world(my_message)
VALUES('Hello World2'), ('Hello World3');

SELECT t.*
	FROM dbo.t_hello_world AS t;

UPDATE dbo.t_hello_world SET my_message = 'Hello World4'
	WHERE my_message = 'Hello World3';

SELECT t.*
	FROM dbo.t_hello_world AS t;