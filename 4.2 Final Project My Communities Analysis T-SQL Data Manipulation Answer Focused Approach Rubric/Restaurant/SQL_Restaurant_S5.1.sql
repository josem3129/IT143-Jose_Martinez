-- Q: What category has the most menu items?

-- A: Let's ask SQL Server and find out...

SELECT
    v.category,
    v.total_items,
    v.current_date_time
INTO dbo.t_category_item_count
FROM dbo.v_category_item_count AS v;