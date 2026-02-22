-- ROW LEVEL FUNCTIONS
-- STRING FUNCTIONs
-- Concat
USE salesdb;
SELECT 
	firstname,
    country,
	CONCAT(firstname,'-',country) AS name_country
FROM customers;

-- Upper
SELECT 
	firstname,
    UPPER(country) AS UpperCaseCountry
FROM customers;

-- Lower
SELECT 
	firstname,
    LOWER(country) AS LowerCaseCountry
FROM customers;

-- Trim
SELECT
	firstname,
    CHAR_LENGTH(firstname) AS len_bef,
    CHAR_LENGTH(TRIM(firstname)) AS len_af
FROM customers;

-- Replace
SELECT 
'123-456-7890',
REPLACE('123-456-7890','-','') AS cleanCode;

SELECT 
'report.txt',
REPLACE('report.txt','.txt','.csv') AS newFileName;

-- Length
SELECT 
LENGTH('Maria') AS lengthOfName,
LENGTH(350) AS lengthOfNumber;

SELECT 
	firstname,
	LENGTH(firstname) AS lengthOfName
FROM customers;

-- Left
SELECT 
	firstname,
    Left(firstname,2) AS firstTwoChar
FROM customers;

-- Right
SELECT
	firstname,
    RIGHT(firstname,2) AS lastTwoChar
FROM customers;
-- Sub-String 
SELECT 
	firstname,
    SUBSTRING(TRIM(firstname),2,LENGTH(firstname)) AS subString
FROM customers;

-- NUMBER FUNCTIONs
-- ROUND Fuction
SELECT 
	3.516,
	ROUND(3.516,2) AS upTo_2,
    ROUND(3.516,1) AS upTo_1,
    ROUND(3.516,0) AS upTo_0;

-- Negative Number 
SELECT 
	-10 AS negativeValue,
    10 AS positiveValue,
    ABS(10) AS AbsoluteValue,
    ABS(-10) AS AbsoluteValue;
    
-- DATE AND TIME FUNCTION
SELECT 
	orderid,
    orderdate,
    shipdate,
    creationtime,
    '2025-08-20' AS HardCoded,
    CURDATE() AS Today,
    CURTIME() AS Time
FROM orders;
-- DAY/MONTH/YEAR Function
SELECT 
	creationtime,
    DAY(creationtime) AS orderDay,
    MONTH(creationtime) AS orderMonth,
    YEAR(creationtime) AS orderYear
FROM orders;
-- DATEPART 
SELECT 
	orderid,
    creationtime,
    EXTRACT(year FROM creationtime) AS yearPart,
    EXTRACT(month FROM creationtime) AS monthPart,
    EXTRACT(day FROM creationtime) AS dayPart,
    EXTRACT(hour FROM creationtime) AS hourPart,
    EXTRACT(minute FROM creationtime) AS minPart,
    EXTRACT(second FROM creationtime) AS secPart,
    EXTRACT(quarter FROM creationtime) AS quarterPart,
    EXTRACT(week FROM creationtime) AS weekDayPart
FROM orders;

SELECT 
	EXTRACT(year FROM orderdate) AS yearPart,
    COUNT(*) AS NoOfOrders
FROM orders
GROUP BY  yearPart;

SELECT 
	EXTRACT(month FROM orderdate) AS monthPart,
    COUNT(*)
FROM orders
GROUP BY monthPart;

SELECT *
FROM orders
WHERE EXTRACT(month FROM orderdate) = 2;

-- FORMATE Specifier
SELECT 
	orderdate,
    FORMAT(creationtime,'dd') AS dd,
    FORMAT(creationtime,'ddd') AS ddd,
    FORMAT(creationtime,'dddd') AS dddd,
    FORMAT(creationtime,'MM') AS MM,
    FORMAT(creationtime,'MMM') AS MMM,
    FORMAT(creationtime,'MMMM') AS MMMM
FROM orders;

SELECT 
	orderid,
	'Day ' + FORMAT(creationtime,'ddd MMM') + 
    ' Q' + EXTRACT(quarter FROM creationtime) + ' ' +
    FORMAT(creationtime,'yyyy hh:mm:ss tt') AS customeFormat
FROM orders;

 -- Convert Funtion
 SELECT 
	orderid, 
	CONVERT(INT ,'123') AS StringTOInt,
	CONVERT(DATE,'2025-08-20') AS StringToDate
FROM orders;

-- CAst
SELECT 
	CAST('123' AS INT) AS stringToInt, 
	CAST(123 AS VARCHAR) AS IntTOVarchar,
    CAST('2025-02-02' AS DATE) AS stringTODAte,
    cretiontime,
    CAST(creationtime AS DATE) AS datePart
FROM orders;
    
SELECT
	creationtime
FROM orders;

-- Mathematical Function
SELECT 
	orderid,
    orderdate,
    DATE_ADD(orderdate,INTERVAL 2 YEAR) AS TwoYearLater,
    DATE_ADD(orderdate,INTERVAL 3 MONTH) AS ThreeMonthLater,
    DATE_ADD(orderdate,INTERVAL -10 DAY) AS TenDaysBefore
FROM orders;

SELECT 
	employeeid,
    birthdate,
    TIMESTAMPDIFF(year,birthdate,CURDATE()) AS AGE
FROM employees;

SELECT 
	orderid,
    orderdate,
    shipdate,
    TIMESTAMPDIFF(DAY,orderdate,shipdate) DAYtoSHIP
FROM orders;

SELECT 
	MONTH(orderdate) AS orderMonth,
	AVG(TIMESTAMPDIFF(day,orderdate,shipdate)) AvgShip
FROM orders
GROUP BY orderMonth;




    



