USE salesdb;

SELECT 
	orderid,
    orderdate,
    sales,
    RANK() OVER(ORDER BY sales DESC)
FROM orders;

 -- FRAME
 SELECT 
	orderid,
    orderdate,
    orderstatus,
    sales,
    SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate
    ROWs BETWEEN CURRENT ROW AND 2 FOLLOWING) totalSales
FROM orders;

SELECT 
	customerid,
    SUM(sales) AS totalSales,
    RANK() OVER(ORDER BY SUM(sales) DESC) rankCustomers
FROM orders
GROUP BY customerid;

-- Aggregate Window Function

SELECT 
	productid,
    sales,
    AVG(sales) OVER( ORDER BY sales) AS avgSales
FROM orders;

-- Count
SELECT 
	orderid,
    customerid,
    orderdate,
	COUNT(*) OVER()  AS orderCount,
    COUNT(*) OVER(PARTITION BY customerid) EachCustomerOrder
FROM orders;

SELECT 
	*,
    COUNT(*) OVER() AS countOfCustomers,
    COUNT(score) OVER() totalScore,
    COUNT(country) OVER() totalCountry
FROM customers;



SELECT 
	customerid,
    COUNT(*) AS orderByEachCus
FROM orders
GROUP BY customerid;

-- Check weather the table 'orders' contain any duplicat rows
SELECT
	orderid,
    COUNT(*) OVER(PARTITION BY orderid) checkPK
FROM orders;

SELECT 
	*
FROM orders_archive;
SELECT
	orderid,
    COUNT(*) OVER(PARTITION BY orderid) checkPK
FROM orders_archive;

SELECT
	*
FROM(
	SELECT
		orderid,
        COUNT(*) OVER(PARTITION BY orderid) checkPK
	FROM orders_archive
    )t 
WHERE checkPK >1;

-- SUM

-- Find the total sales across all orders
-- And the total sales for each product
-- Additionally provide details such order Id,order date 

SELECT 
	productid,
    orderid,
    orderdate,
    sales,
    SUM(sales) OVER() totalSales,
	SUM(sales) OVER(PARTITION BY productid) AS totalSalesByProdcut
FROM orders;

-- Find the percentage contribution of each product's sales to the total sales
SELECT 
	orderid,
    productid,
    sales,
    SUM(sales) OVER() AS totalSales,
    ROUND(CAST(sales AS Float)/SUM(sales) OVER() *100 ,2) As eachPerContri
FROM orders;
    
-- Average Function

-- Find the average sales across all orders
-- and the average sales for each product
-- Additionally provide details such as orderid and order date

SELECT 
	orderid,
    orderdate,
    sales,
    productid,
    AVG(COALESCE(sales,0)) OVER() AS avgSales,
    AVG(COALESCE(sales,0)) OVER(PARTITION BY productid) AS avgSalesByProducts
FROM orders;

-- Find the average scores of customers
-- Additionally provide details such as customerid and Lastname

SELECT 
	customerid,
    firstname,
    COALESCE(lastname,'N/A'),
    score,
    AVG(COALESCE(score,0)) OVER() AS avgScore
FROM customers;
-- Find all the orders where sales are higher
 -- than the average sales across all the orders
-- In this query we can't use the 'WHERE' clause directly 
-- because it is not allowed in the window function
SELECT
	*
FROM(
	SELECT 
		orderid,
		orderdate,
		productid,
		sales,
		AVG(COALESCE(sales,0)) OVER() AS avgSales
	FROM orders
)t WHERE sales > avgSales;

-- MIN/MAX

-- Find the highest & lowest sales across all orders
-- and the highest & lowest sales for each product
-- Additionally provide details such as orderid and order date
SELECT 
	orderid,
    orderdate,
    sales,
    productid,
    MAX(COALESCE(sales,0)) OVER() AS maxSaleWithoutFilter,
    MIN(COALESCE(sales,0)) OVER() AS minSaleWithoutFilter,
    MAX(COALESCE(sales,0)) OVER(PARTITION BY productid) AS maxSale,
    MIN(COALESCE(sales,0)) OVER(PARTITION BY productid) AS minSale
FROM orders;

-- Show the employee who have the highest salaries
SELECT
	*
FROM(
    SELECT 
		*,
		MAX(COALESCE(salary,0)) OVER() AS maxSalary
        FROM employees
) t WHERE salary = maxSalary;

-- Calculate the deviation of each sale from the both
-- the minimum and maximum sale amounts
SELECT 
	orderid,
    orderdate,
    productid
    sales,
    MAX(sales) OVER() highestSales,
    MIN(sales) OVER() lowestSales,
    sales - MIN(sales) OVER() deviationFromMin,
	MAX(sales) OVER() - sales  AS deviationFromMax
FROM orders;
    
-- Calculate the moving/running average of the sales
-- for each product over time

SELECT 
	orderid,
    productid,
    orderdate,
    sales,
    AVG(sales) OVER(PARTITION BY productid) AvgByProductId,
    AVG(sales) OVER(PARTITION BY productid ORDER BY orderdate) MovingAvg 
FROM orders;

-- Calculate moving average of sales for each product over time ,including only the next orders
SELECT 
	orderid,
    orderdate,
    productid,
    sales,
    AVG(sales) OVER(PARTITION BY productid ORDER BY orderdate) AS runningAvg,
    AVG(sales) OVER(PARTITION BY productid ORDER BY orderdate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) AS rollingAverage
FROM orders;
































    
    
    
    
    
    
    
    
    
    
    















