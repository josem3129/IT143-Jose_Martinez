-- Q: What category has the most menu items?

-- A: Let's ask SQL Server and find out...

SELECT TOP 1
       category,
       COUNT(*) AS total_items
FROM dbo.menu_items
GROUP BY category
ORDER BY total_items DESC;