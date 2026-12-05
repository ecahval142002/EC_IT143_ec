--Testing if the trigger works as intended with different statements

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