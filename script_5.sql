-- SQL JOINS 
USE mydatabase;
-- No Join
SELECT *
FROM customers;

SELECT *
FROM orders;

-- Inner Join
SELECT *
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id;

SELECT 
	c.id,
    c.first_name,
    c.score,
    o.order_id,
    o.order_date,
    o.sales
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id;

-- Left Joins
SELECT 
	c.id,
    c.first_name,
    o.order_id,
    c.score,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;

-- Right Join
SELECT 
	c.id,
    c.first_name,
    o.order_id,
    o.sales,
    c.score
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;

-- Similar result using left join
SELECT 
	c.id,
    c.first_name,
    o.order_id,
    o.sales,
    c.score
FROM orders AS o
LEFT JOIN customers AS c
ON o.customer_id = c.id;

-- Full Join
SELECT 
	c.id,
    c.first_name,
    o.order_id,
    o.sales    
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.order_id
UNION
SELECT 
	c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;
-- Advanced SQL Joins
-- Left Anti Join
SELECT 
	c.id,
    c.first_name,
    c.score AS prevScore
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

-- Right Anti Join
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;
-- without using right join
SELECT *
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Full Anti Join
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL
UNION
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;








