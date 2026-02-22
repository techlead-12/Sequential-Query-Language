USE mydatabase;
-- Join Operation
-- No join
SELECT *
FROM customers;

SELECT *
FROM orders;
-- Inner Join
SELECT 
	id,
    first_name,
    order_id,
    sales
FROM customers AS C
INNER JOIN orders AS O
ON C.id = O.customer_id;