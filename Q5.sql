-- List the top 5 most ordered pizza types(NAME) along with their quantities.


-- STEP 1 = BRING PIZZA'S NAME AND QUANTITY TOGETHER  
-- NOTE = IN THIS QUERY NESTED JOIN HAPPEN MEANS 3 TABLE JOIN TOGETHER AND THE COMMON TABLE IN 'PIZZAS'
SELECT pizza_types.name, order_details.QUANTITY
 FROM pizza_types INNER JOIN  pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id 
INNER JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id;

-- STEP 2 = ADD ALL QUANTITY TOGETHER BY GROUP BY
SELECT pizza_types.name, (SUM(order_details.QUANTITY)) AS TOTAL
 FROM pizza_types INNER JOIN  pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id 
INNER JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
GROUP BY pizza_types.name ;

-- STEP 3 = SHORT OUT TOP 5 MOST ORDERED PIZZA BY ORDER BY
SELECT pizza_types.name, (SUM(order_details.QUANTITY)) AS TOTAL
 FROM pizza_types INNER JOIN  pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id 
INNER JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
GROUP BY pizza_types.name 
ORDER BY TOTAL DESC LIMIT 5;