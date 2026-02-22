-- Multiple Joins
SELECT 
	o.orderid,
    o.sales,
    c.firstname AS CustomerFirstName,
    c.lastname AS CustomerLastName,
    p.productid AS ProductId,
    p.product AS ProductName,
    p.price,
    e.firstname AS EmployeeFirstName,
    e.lastname AS EmployeeLastName
FROM orders AS o
LEFT JOIN customers AS c
ON o.customerid = c.customerid
LEFT JOIN products AS p
ON o.productid = p.productid
LEFT JOIN employees as e
ON o.salespersonid = e.employeeid;
