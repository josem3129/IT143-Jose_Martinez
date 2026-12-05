DROP VIEW IF EXISTS dbo.v_total_pizza_types;
GO

CREATE VIEW dbo.v_total_pizza_types
AS

/****************************************************************************************************
Name: dbo.v_total_pizza_types

Purpose:
Create the total amount of pizzas found view

Modification Log:

Ver      Date         Author       Description
-----    ----------   -----------  ----------------------------------------
1.0      11/20/2026   JMartinez    Built this script for EC IT143

Runtime:
1s

Notes:
This script exists to help me learn Step 4 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.

This view identifies the menu category that contains the highest number
of menu items and prepares the data for loading into a table.

Question:
How many pizza types are found?

****************************************************************************************************/

SELECT COUNT(*) AS pizza_names,
       GETDATE() AS current_date_time
FROM dbo.pizza_types;
GO