/*************************************************************************************************
NAME:    EC_IT143_W5.2_Pizza_jm
PURPOSE: Answer business questions related to the Pizza Orders dataset.

MODIFICATION LOG:
Ver      Date         Author           Description
-----    ----------   ---------------  ----------------------------------------------------------
1.0      11/25/2026   Jose Martinez    Created Week 5.2 Pizza analysis script.

RUNTIME:
0m 0s

NOTES:
This script answers four stakeholder questions using data from the Pizza
Orders database.
*************************************************************************************************/

-- Q5: Which pizza types sold the highest total quantities during the summer months?
-- Author: Jose Martinez

-- A5: This query calculates total quantities sold for each pizza type during
-- June, July, and August.

SELECT
    pt.name AS pizza_type,
    SUM(od.quantity) AS total_quantity_sold
FROM orders o
INNER JOIN pizza_order_details od
    ON o.order_id = od.order_id
INNER JOIN pizzas p
    ON od.pizza_id = p.pizza_id
INNER JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE MONTH(o.date) IN (6, 7, 8)
GROUP BY
    pt.name
ORDER BY
    total_quantity_sold DESC;

-- Q6: Which month generated the highest gross profit from vegetarian pizza sales
-- across the year?
-- Author: Jose Martinez

-- A6: This query calculates monthly revenue generated from vegetarian pizzas.

SELECT
    DATENAME(MONTH, o.date) AS sales_month,
    MONTH(o.date) AS month_number,
    SUM(od.quantity * p.price) AS total_revenue
FROM orders o
INNER JOIN pizza_order_details od
    ON o.order_id = od.order_id
INNER JOIN pizzas p
    ON od.pizza_id = p.pizza_id
INNER JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE pt.category = 'Veggie'
GROUP BY
    DATENAME(MONTH, o.date),
    MONTH(o.date)
ORDER BY
    total_revenue DESC;

-- Q7: Which pizza size achieved the highest total unit sales during the month of May?
-- Author: Jose Martinez

-- A7: This query calculates total quantities sold by pizza size during May.

SELECT
    p.size,
    SUM(od.quantity) AS total_units_sold
FROM orders o
INNER JOIN pizza_order_details od
    ON o.order_id = od.order_id
INNER JOIN pizzas p
    ON od.pizza_id = p.pizza_id
WHERE MONTH(o.date) = 5
GROUP BY
    p.size
ORDER BY
    total_units_sold DESC;

-- Q8: Which pizza category generated the highest total revenue?
-- Author: Nnamdi Stanley Ijezie

-- A8: This query calculates revenue and quantity sold by pizza category.

SELECT
    pt.category,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * p.price) AS total_revenue
FROM pizza_order_details od
INNER JOIN pizzas p
    ON od.pizza_id = p.pizza_id
INNER JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY
    pt.category
ORDER BY
    total_revenue DESC;
