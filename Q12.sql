-- Q12.Analyze the cumulative revenue generated over time.


-- STEP 1 == FIND REVENVE ACCORDING TO DATE
select orders.ORDER_DATE ,
sum(order_details.QUANTITY * pizzas.price) as revenue
from order_details join orders on order_details.ORDER_ID = orders.ORDER_ID 
join pizzas on pizzas.pizza_id = order_details.PIZZA_ID
group by orders.ORDER_DATE;





-- STEP 2== CALCULATE CUMULATIVE REVENVE
SELECT ORDER_DATE,
SUM(REVENUE) OVER(order by order_date) AS CUMULATIVE_REVENUE

from

(select orders.ORDER_DATE ,
sum(order_details.QUANTITY * pizzas.price) as revenue
from order_details join orders on order_details.ORDER_ID = orders.ORDER_ID 
join pizzas on pizzas.pizza_id = order_details.PIZZA_ID
group by orders.ORDER_DATE) as subQuery;