CREATE TRIGGER trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS

/***************************************************************************************************

NAME:
    dbo.trg_hello_world_last_mod

PURPOSE:
    Hello World - Last Modified Date Trigger

MODIFICATION LOG:

Ver     Date        Author      Description
-----   ----------  ----------  -------------------------------------------------------
1.0     12/01/2026  JM          Built this script for EC IT143

RUNTIME:
1s

NOTES:
Keep track of the last modified date for each row in the table.

***************************************************************************************************/

UPDATE dbo.t_hello_world
   SET last_modified_date = GETDATE()
WHERE my_message IN
(
    SELECT DISTINCT
           my_message
    FROM Inserted
);
GO