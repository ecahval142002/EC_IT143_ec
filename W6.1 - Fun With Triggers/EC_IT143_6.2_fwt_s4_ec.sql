CREATE TRIGGER dbo.last_updated 
    ON dbo.t_hello_world
AFTER UPDATE 
AS 

/***********************************************************************************
******************************
NAME: EC_143_FunWithTriggers
PURPOSE: Exploring building triggers in sql
MODIFICATION LOG:
Ver Date Author Description
----- ---------- -----------
-------------------------------------------------------------------------------
1.0 12/04/2026 ECAHUA 1. Script Build for IT143
RUNTIME:
0m 10s
NOTES:
This part creates the trigger for testing
***********************************************************************************
*******************************/
    UPDATE dbo.t_hello_world
        SET last_modified_date = GETDATE()
    WHERE my_message IN
    (
        SELECT DISTINCT
            my_message
        FROM inserted
);
        