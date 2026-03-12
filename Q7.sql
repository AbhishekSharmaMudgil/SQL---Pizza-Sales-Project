-- Q7.Determine the distribution of orders by hour of the day.

SELECT * FROM orders;

SELECT HOUR(ORDER_TIME) FROM ORDERS;

SELECT hour(ORDER_TIME), COUNT(ORDER_ID) FROM ORDERS
GROUP BY hour(ORDER_TIME);