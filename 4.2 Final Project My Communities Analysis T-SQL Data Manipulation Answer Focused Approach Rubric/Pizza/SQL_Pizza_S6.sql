-- Q: How many pizza types are found?

-- A: Let's ask SQL Server and find out...

--1) Reaload data
TRUNCATE TABLE dbo.t_total_pizza_types;

INSERT INTO dbo.t_total_pizza_types
SELECT v.pizza_names,
       v.current_date_time
FROM dbo.v_total_pizza_types AS v;
--2) Review results
SELECT *
FROM dbo.t_total_pizza_types;