USE mydatabase;

-- Comparison Operator
SELECT *
FROM customers
WHERE country = 'Germany';

SELECT *
FROM customers
WHERE country <> 'Germany';
-- OR
SELECT *
FROM customers
WHERE country != 'Germany';

SELECT *
FROM customers
WHERE score > 500;

SELECT *
FROM customers
WHERE score >= 500;

SELECT *
FROM customers
WHERE score < 500;


SELECT *
FROM customers
WHERE score <= 500;

-- Logical Operator 

SELECT *
FROM customers
WHERE country = 'USA' AND score > 500; -- Minimum Rows

SELECT *
FROM customers
WHERE country = 'USA' OR score > 500; -- Maximum Rows

UPDATE customers
SET score = 0
WHERE id = 5;

SELECT *
FROM customers
WHERE NOT score < 500;

-- Range operator 
SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500;
-- OR
SELECT *
FROM customers
WHERE score >= 100  AND  score <= 500;

-- Membership Operator
SELECT *
FROM customers 
WHERE country IN ('Germany','USA'); -- this has a faster execution 

-- OR
SELECT *
FROM customers
WHERE country = 'Germany' OR country = 'USA';

-- Search operator
SELECT *
FROM customers
WHERE first_name LIKE 'M%';

SELECT *
FROM customers
WHERE first_name LIKE '%n';

SELECT *
FROM customers
WHERE first_name LIKE'%r%';

SELECT *
FROM customers
WHERE first_name LIKE '__r%';

 

