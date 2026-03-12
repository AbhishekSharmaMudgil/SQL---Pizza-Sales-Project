-- Q6.Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT (pizza_types.category) AS PIZZA_CATEGORY, (SUM(ORDER_DETAILS.QUANTITY)) AS TOTAL_QUANTITY  
FROM order_details
 INNER JOIN PIZZAS ON order_details.PIZZA_ID = pizzas.pizza_id
INNER JOIN pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.category ;