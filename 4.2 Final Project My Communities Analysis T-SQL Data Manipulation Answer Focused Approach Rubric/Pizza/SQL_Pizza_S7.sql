CREATE PROCEDURE dbo.usp_total_pizza_types_load
AS
/****************************************************************************************************
Name: dbo.usp_total_pizza_types_load

Purpose:
Load the Pizza Types Count Table

Modification Log:

Ver      Date         Author       Description
-----    ----------   -----------  ----------------------------------------
1.0      11/18/2026   JMartinez    Built this script for EC IT143

Runtime:
1s

Notes:
This script exists to help me learn Step 7 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.

This stored procedure reloads the table containing the total number
of pizza types and displays the results.

Question:
How many pizza types are found?

****************************************************************************************************/

BEGIN
    --1) Reload data
    TRUNCATE TABLE dbo.t_total_pizza_types;

    INSERT INTO dbo.t_total_pizza_types
    SELECT v.pizza_names,
           v.current_date_time
    FROM dbo.v_total_pizza_types AS v;

    --2) Review results
    SELECT *
    FROM dbo.t_total_pizza_types;

END;
GO