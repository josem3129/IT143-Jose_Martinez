-- Q: How many pizza types are found?

-- A: Let's ask SQL Server and find out...

SELECT v.pizza_names,
       v.current_date_time
INTO dbo.t_total_pizza_types
FROM dbo.v_total_pizza_types AS v;