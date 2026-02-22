-- SQL Task
USE mydatabase;

SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL;

--  Cross Join
SELECT *
FROM customers AS c
CROSS JOIN orders AS o;




