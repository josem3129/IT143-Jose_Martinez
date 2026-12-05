CREATE PROCEDURE dbo.usp_hello_world_load
AS

/****************************************************************************************************
Name: dbo.usp_hello_world_load

Purpose:
Load the Hello World Table

Modification Log:

Ver      Date         Author       Description
-----    ----------   -----------  ----------------------------------------
1.0      11/18/2026   JMartinez    Built this script for EC IT143

Runtime:
1s

Notes:
This script exists to help me learn Step 7 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.
****************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_hello_world;

    INSERT INTO dbo.t_hello_world
    SELECT v.my_message
         , v.current_date_time
    FROM dbo.v_hello_world_load AS v;

    -- 2) Review results

    SELECT t.*
    FROM dbo.t_hello_world AS t;

END;
GO