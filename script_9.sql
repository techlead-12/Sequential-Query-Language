-- SET OPERATION 
-- UNION Operator
USE salesdb;
SELECT 
	e.firstName AS FirstName,
    e.lastname AS LastName
FROM employees AS e
UNION
SELECT 
	c.firstName,
    c.lastname
FROM customers AS c;

-- UNION ALL operator
SELECT 
 	e.firstname AS FirstName,
    e.lastname AS LastName
FROM employees AS e
UNION ALL
SELECT 
	c.firstname,
    c.lastname
FROM customers AS c;

-- Except operator (-)
SELECT 
	e.firstname AS FirstName,
    e.lastname As LastName
FROM employees AS e
EXCEPT	-- does not support in Mysql
SELECT 
	c.firstname 
    c.lastname
FROM customers AS c;

-- Intersect Operator 
SELECT 
	c.firstname AS FirstName,
    c.lastname AS LastName 
FROM customers AS c
INTERSECT -- does not support in MYsql
SELECT 
	e.firstname, 
    e.lastname 
FROM employees AS e;
-- ####### ___USE CASES__####### -- 
-- Combining the order and orderArchives 
SELECT 
	'OrderArchives' AS sourceTable,
	orderid,
    productid,
    customerid,
    salespersonid,
    orderdate,
    shipdate,
    orderstatus,
    shipaddress,
    billaddress,
    quantity,
    sales,
    creationtime
FROM orders
UNION
SELECT 
	'Order' AS sourceTable,
	orderid,
    productid,
    customerid,
    salespersonid,
    orderdate,
    shipdate,
    orderstatus,
    shipaddress,
    billaddress,
    quantity,
    sales,
    creationtime
FROM orders_archive 
ORDER BY orderid;










	

    
    





