-- Q11.Calculate the percentage contribution of each pizza category to total revenue.


SELECT pizza_types.category, 

round
(
(
SUM(order_details.QUANTITY*pizzas.price) / 	
(SELECT SUM(ORDER_DETAILS.QUANTITY * PIZZAS.PRICE) AS TOTAL_REVENUE FROM ORDER_DETAILS 
INNER JOIN PIZZAS ON order_details.PIZZA_ID=pizzas.pizza_id)
) * 100,2  
)as Percentage

FROM pizza_types inner JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
INNER JOIN order_details ON order_details.PIZZA_ID = pizzas.pizza_id
group by pizza_types.category
order by Percentage desc ;


-- SELECT SUM(ORDER_DETAILS.QUANTITY * PIZZAS.PRICE) AS TOTAL_REVENUE FROM ORDER_DETAILS INNER JOIN PIZZAS ON order_details.PIZZA_ID=pizzas.pizza_id;
