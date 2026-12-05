DROP VIEW IF EXISTS dbo.v.hello_world_load;
GO

CREATE VIEW dbo.v_hello_world_load
AS

/****************************************************************************************************
Name: dbo.v_hello_world_load
purpose: create the Hello World - Load view 

Medification Log: 
Ver			Date			Author			Description
------	----------		-----------		----------------
1.0			11/18/2026	Jmartinez		1.Built this script for EC IT143

Runtime:
1s

Notes:
This script exist to help me learn step 4 of 8 the answer focused approach for T-SQL Manipulation 
******************************************************************************************************/

SELECT 'Hello World' AS my_message
	, GETDATE() AS current_date_time;