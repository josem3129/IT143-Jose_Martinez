/****************************************************************************************************
Name: dbo.v_category_item_count

Purpose:
Create the Restaurant Menu Category Count Load View

Modification Log:

Ver      Date         Author       Description
-----    ----------   -----------  ----------------------------------------
1.0      11/18/2026   JMartinez    Built this script for EC IT143

Runtime:
1s

Notes:
This script exists to help me learn Step 4 of 8 in the Answer-Focused
Approach for T-SQL Data Manipulation.

This view identifies the menu category that contains the highest number
of menu items and prepares the data for loading into a table.

Question:
What category has the most menu items?

****************************************************************************************************/

DROP VIEW IF EXISTS dbo.v_category_item_count;
GO

CREATE VIEW dbo.v_category_item_count
AS

SELECT TOP 1
       category,
       COUNT(*) AS total_items,
       GETDATE() AS current_date_time
FROM dbo.menu_items
GROUP BY category
ORDER BY total_items DESC;
GO