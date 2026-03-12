-- Q13.Determine the top 3 most ordered pizza types(name) based on revenue for each pizza category.


-- STEP -1 == TAKE OUT CATEGORY NAME AND REVENUE
SELECT pizza_types.category,pizza_types.name,
SUM(order_details.QUANTITY * pizzas.price) AS REVENUE
FROM pizza_types inner JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
inner JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
group by Pizza_types.category,pizza_types.name; 


-- STEP -2 == GIVE RANKS TO THE TABLE
SELECT CATEGORY,NAME,REVENUE,
RANK() OVER(PARTITION BY CATEGORY ORDER BY REVENUE DESC) AS RANKS
FROM
(SELECT pizza_types.category,pizza_types.name,
SUM(order_details.QUANTITY * pizzas.price) AS REVENUE
FROM pizza_types inner JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
inner JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
group by Pizza_types.category,pizza_types.name) AS subQuery; 


-- STEP 3 == LIST OUT TOP 3 BY PIZZA CATEGORY
SELECT NAME, REVENUE
FROM
(SELECT CATEGORY,NAME,REVENUE,
RANK() OVER(PARTITION BY CATEGORY ORDER BY REVENUE DESC) AS RANKS
FROM
(SELECT pizza_types.category,pizza_types.name,
SUM(order_details.QUANTITY * pizzas.price) AS REVENUE
FROM pizza_types inner JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
inner JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
group by Pizza_types.category,pizza_types.name) AS subQuery) AS subQuery2
WHERE RANKS<=3; 

