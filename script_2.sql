USE mydatabase;

SELECT *
FROM customers;

SELECT *
FROM orders;

SELECT 123 as random_Number;

SELECT 
	id,
    firstName,
    'New Customer' AS customerType
FROM customers;

-- DDL 
-- CREATE Command 
CREATE TABLE persons(
	id INT NOT NULL,
    person_name VARCHAR(50),
    birth_date DATE ,
    phone VARCHAR(15)  NOT NULL ,
	CONSTRAINT pk_persons PRIMARY KEY(id)
);

SELECT *
FROM persons;

-- ALTER Command
ALTER TABLE persons
ADD COLUMN  email VARCHAR(50) NOT NULL;

SELECT *
FROM persons;

ALTER TABLE persons
DROP COLUMN email;

DROP TABLE persons;
SELECT *
FROM customers;
-- DML 
-- insert
INSERT INTO customers (id,first_name,country,score) VALUES 
(6,'Smith','UAE',1000),(7,'Aditya','India',600);

INSERT INTO customers (id,first_name,country,score) VALUES
(8,'Anna','USA', NULL),(9,'Sam',NULL,100);
INSERT INTO customers (id,first_name) VALUES
(10,'Maxine');


-- INSERT using select command
CREATE TABLE persons(
	id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    DOB DATE,
    phone VARCHAR(13) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY (id)
);

INSERT INTO persons(id,person_name,DOB,phone)
SELECT 
	id,
	first_name,
	NULL,
	'Unknown'
FROM customers;


-- UPDATE Command;
UPDATE  customers
	SET score = 0
WHERE id = 6;

UPDATE customers
	SET score = 0,
		country = 'UK'
WHERE id = 10;

SELECT *
FROM customers;

UPDATE customers
SET score = 0
WHERE id = 8;

DELETE FROM customers
WHERE id > 5;

DELETE FROM persons;
-- or
TRUNCATE TABLE persons;



