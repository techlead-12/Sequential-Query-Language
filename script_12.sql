-- Case statement

 SELECT *
 FROM orders;
 
 SELECT 
	orderid,
	sales,
CASE 
	WHEN sales > 50 THEN 'Higher'
    WHEN sales >20 THEN 'Medium'
    ELSE 'Low'
END AS Category
FROM orders;

SELECT 
	Category,
	SUM(sales) AS totalSales
FROM(
	SELECT 
	orderid,
	sales,
CASE 
	WHEN sales > 50 THEN 'Higher'
    WHEN sales >20 THEN 'Medium'
    ELSE 'Low'
END AS Category
FROM orders
)t
GROUP BY Category
ORDER BY totalSales DESC;

SELECT *
FROM employees;

SELECT 
	employeeid,
    firstname,
    gender,
CASE 
	WHEN gender = 'M' THEN 'Male'
    WHEN gender = 'F' THEN 'Female'
    ELSE 'Unknown'
END AS FullGender
FROM employees;


SELECT DISTINCT
	country
FROM customers;

SELECT 
	customerid,
    firstname,
    country,
	CASE
		WHEN country = 'Germany' THEN 'DE'
        WHEN country = 'USA' THEN 'US'
        ELSE 'N/A'
	END AS countryAbbr
FROM customers;
--  OR 
SELECT 
	customerid,
    firstname,
    country,
    CASE
		WHEN country = 'Germany' THEN 'DE'
        WHEN country = 'USA' THEN 'US'
        ELSE 'N/A'
	END AS countryAbbr
FROM customers; 

SELECT 
	customerid,
    firstname,
    lastname,
    score,
    AVG(COALESCE(score,0)) OVER() AS avgScore
FROM customers;
-- OR
SELECT 
	customerid,
    firstname,
    lastname,
    score,
    AVG(CASE
		WHEN score IS NULL THEN 0
        ELSE score
	END)OVER() AS avgScore,
    AVG(score) OVER() AS notCleanAvg
FROM customers;

SELECT 
    customerid,
    SUM(CASE 
		WHEN sales > 30 THEN 1
        ELSE 0
	END) AS totalOrdersHighSales,
    COUNT(*) totalOrders
FROM orders
GROUP  BY customerid;


