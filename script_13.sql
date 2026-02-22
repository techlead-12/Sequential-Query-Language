-- Aggregate Function
SELECT 
	customerid,
	COUNT(*) OVER() AS normalCount
FROM customers;

SELECT 
	customerid,
	COUNT(*) AS normalCount,
    SUM(sales) AS totalSales,
	AVG(COALESCE(sales,0)) AS avgOfSales,
    MAX(sales) AS highestSales,
    MIN(sales) AS lowestSales
FROM orders
GROUP BY customerid;

SELECT 
	customerid,
	COUNT(*) normalCount,
    SUM(score) AS totalScore,
    AVG(COALESCE(score,0)) AS avgScore,
    MAX(score) AS maxScore,
    MIN(score) AS minScore
FROM customers
GROUP BY customerid;