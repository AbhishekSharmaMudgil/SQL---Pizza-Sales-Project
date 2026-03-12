-- Retrieve the total number of orders placed.


-- select count(*) from orders;
 -- or
 
 select count(order_id) as TOTAL_ORDERS from orders;
