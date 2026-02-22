-- Null function
USE salesdb;

-- ISNULL Function / COALESCE
SELECT *
FROM orders;

SELECT 
	customerid,
    score,
	AVG(score) OVER() AS avgScore,
	AVG(COALESCE(score,0)) OVER() avgScore2
FROM customers;

SELECT
	customerid,
    firstname,
    lastname,
    score AS initiallScore,
    CONCAT(COALESCE(firstname,''),' ',COALESCE(lastname,'')) AS fullName,
	COALESCE(score,0) + 10 AS scoreWithBonus 
FROM customers;

SELECT 
	customerid,
    firstname,
    score AS initialScore
FROM customers
ORDER BY CASE WHEN score IS NULL THEN 1 ELSE 0 END, score;

-- NULLIF
SELECT *
FROM products;

UPDATE products
	SET price = 15
WHERE productid = 102;

SELECT 
	productid,
    product,
    price AS initialPrice,
    NULLIF(price,-1) AS changedprice
FROM products;

SELECT
	orderid,
    sales,
    quantity,
    COALESCE(sales/NULLIF(quantity,0),0) AS salesPrice
FROM orders;

-- IS NULL

SELECT*
FROM orders
WHERE shipaddress IS NOT NULL;

SELECT*
FROM orders;

SELECT *
FROM customers
WHERE score IS NULL;

SELECT *
FROM customers
WHERE score IS NOT NULL;

SELECT 
	c.*,-- All the rows in the customers table
	o.orderid
FROM customers AS c
LEFT JOIN orders AS o
ON c.customerid = o.customerid
WHERE o.customerid IS NULL;

WITH orders AS(
SELECT 1 Id,'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  ' 
)
SELECT *,
LENGTH(Category) AS  CategoryLength,
LENGTH(TRIM(Category)) AS policy1,
NULLIF(TRIM(Category),'') AS policy2,
COALESCE(NULLIF(TRIM(Category),''),'unknown') AS policy3
FROM orders;

    




