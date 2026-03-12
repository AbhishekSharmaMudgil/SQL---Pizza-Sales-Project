-- Q8.Join relevant tables to find the category-wise distribution of pizzas

SELECT * FROM pizza_types;

SELECT  CATEGORY, COUNT(NAME) FROM pizza_types
GROUP BY CATEGORY ;
