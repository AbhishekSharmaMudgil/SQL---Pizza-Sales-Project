-- Identify the highest-priced pizza name.

-- SIMPLY BY PIZZA ID
-- SELECT * FROM PIZZAS ORDER BY PRICE DESC LIMIT 1;



SELECT pizza_types.name,pizzas.price FROM pizza_types INNER JOIN pizzas ON pizza_types.pizza_type_id=pizzas.pizza_type_id 
order by pizzas.price desc limit 1;