-- Q: What category has the most menu items?

-- A: Let's ask SQL Server and find out...

--1) Reload Data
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

--2) Review Results
SELECT *
FROM dbo.t_category_item_count;