-- Windows Function
SELECT 
    SUM(sales) AS totalSales
FROM orders;

SELECT
	productid,
    orderid,
    orderdate,
    SUM(sales) OVER(PARTITION BY productid) AS totalSalesOfEachProduct
FROM orders;

SELECT 
	productid,
    orderid,
    orderdate,
    orderstatus,
    sales,
    SUM(sales) OVER() AS totalSales,
	SUM(sales) OVER(PARTITION BY productid) AS totalSalesOfEachProduct,
    SUM(sales) OVER(PARTITION BY productid,orderstatus) AS salesByProductAndStatus    
FROM orders;

SELECT 
	orderid,
    orderdate,
    sales,
    RANK() OVER(ORDER BY sales DESC) RankSales
FROM orders;

