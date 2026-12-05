-- Q: How to extract first name from Contact Name?

-- A: Well, here is your problem...
-- CustomerName = Alejandra Camino -> Alejandra
-- Google search "How to extract first name from combined name tsql stack overflow"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
--LEN - https://www.w3schools.com/sql/func_sqlserver_len.asp
--CHARINDEX - https://www.w3schools.com/sql/func_sqlserver_charindex.asp

SELECT t.ContactName
     , SUBSTRING
       (
           t.ContactName,
           CHARINDEX(' ', t.ContactName + ' ') + 1,
           LEN(t.ContactName)
       ) AS last_name
    FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;