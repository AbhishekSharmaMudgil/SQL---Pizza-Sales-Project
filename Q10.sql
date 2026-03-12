-- Q10.Determine the top 3 most ordered pizza types(NAMES) based on revenue.

SELECT pizza_types.NAME, SUM(order_details.QUANTITY*pizzas.price) AS SUM
FROM pizza_types inner JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
INNER JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
group by pizza_types.name
order by SUM DESC LIMIT 3;