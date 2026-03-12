-- Q9.Group the orders by date and calculate the average number of pizzas ordered per day.

-- STEP 1== FIND TOTAL QUANTITY PER DAY
SELECT ORDERS.ORDER_DATE, SUM(order_details.QUANTITY) AS SUMQUANTITY
FROM ORDERS JOIN order_details ON orders.ORDER_ID = order_details.ORDER_ID
group by ORDERS.ORDER_DATE;


-- STEP 2 = FIND AVG OF TOTAL
SELECT AVG(QUANTITY) FROM
(SELECT ORDERS.ORDER_DATE, SUM(order_details.QUANTITY) AS QUANTITY
FROM ORDERS JOIN order_details ON orders.ORDER_ID = order_details.ORDER_ID
group by ORDERS.ORDER_DATE) 
AS SUBQUERY ;
