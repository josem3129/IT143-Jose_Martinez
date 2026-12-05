/****************************************************************************************************
Name: dbo.usp_category_item_count_load

Purpose:
Load the Restaurant Menu Category Count Table

Modification Log:

Ver      Date         Author       Description
-----    ----------   -----------  ----------------------------------------
1.0      11/18/2026   JMartinez    Built this script for EC IT143

Runtime:
1s

Notes:
This script exists to help me learn Step 7 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.

This stored procedure reloads the table containing the menu category
with the highest number of menu items and displays the results.

Question:
What category has the most menu items?

****************************************************************************************************/
CREATE PROCEDURE dbo.usp_category_item_count_load
AS
BEGIN

    TRUNCATE TABLE dbo.t_category_item_count;

    INSERT INTO dbo.t_category_item_count
    (
        category,
        total_items,
        current_date_time
    )
    SELECT
        v.category,
        v.total_items,
        v.current_date_time
    FROM dbo.v_category_item_count AS v;

    SELECT *
    FROM dbo.t_category_item_count;

END;
GO