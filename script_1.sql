USE mydatabase;

SELECT *FROM
customers;

SELECT *FROM
orders;

-- choosing the specific column from the database 
 SELECT 
	 first_name,
	 country,
	 score
 FROM customers;
 
 -- Using the where clause 
 
SELECT *
FROM customers
WHERE score > 500;

SELECT 
	first_name,
	country
FROM customers
WHERE score > 0;

SELECT *
FROM customers
WHERE country = 'Germany';

-- Sorting the data with order by clause 

SELECT *
FROM customers
ORDER BY score DESC; -- DESCENDING ORDER

SELECT *
FROM customers
ORDER BY score ASC; -- ASCENDING ORDER

-- Nested Sorting
SELECT *
FROM customers 
ORDER BY 
	country ASC;-- this query will sort the table on the basis of country but it will provide the inappropriate result to overcome this we use nested sort 
 
SELECT *
FROM customers
ORDER BY 
	country ASC,
    score DESC;
 
-- Group By
SELECT 
	country as customer_country,
    SUM(score) as total_Score
FROM customers
GROUP BY country;

-- Filteration using having clause 
SELECT 
	country,
    SUM(score) as total_sum
FROM customers
GROUP BY country 
HAVING total_sum > 800;

SELECT 
	country,
    AVG(score) as avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING avg_score > 430
ORDER BY avg_score DESC;

-- Distinct : Help to remove the duplicates in column.
SELECT DISTINCT
	country as Unique_Country
FROM customers;

-- Top (LIMIT) : restrict the number of the rows
SELECT *
FROM customers
LIMIT 3;

SELECT *
FROM customers
ORDER BY score DESC
LIMIT 3;

SELECT *
FROM customers
ORDER BY score 
LIMIT 2;

SELECT *
FROM orders
ORDER BY order_date
LIMIT 2;

use mydatabase;
SELECT 
	country,
    COUNT(*) AS numberOfCustomer,
    SUM(score) AS totalScore
FROM customers
GROUP BY country;

SELECT *
FROM customers;

SELECT 
	country,
    SUM(score) totalScore 
FROM customers
GROUP BY country
HAVING totalScore > 400;

SELECT 
	country,
    COUNT(*)
FROM customers
GROUP BY country
HAVING COUNT(*) >= 1;

SELECT distinct
	country
FROM customers;

SELECT *
FROM customers
LIMIT 4;

INSERT INTO customers (id,first_name,country,score) VALUES 
(11,'Krishna','India',560);

UPDATE customers
SET score = 760
WHERe id = 11;

DELETE FROM customers
WHERE id = 9 AND score = 100;
SELECT *
FROM customers;
