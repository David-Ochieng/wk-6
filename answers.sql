USE salesDB;
-- question one
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode
FROM employees AS e
INNER JOIN offices AS o
    ON e.officeCode = o.officeCode;

-- question two
SELECT 
    p.productName,
    p.productvendor,
    p.productLine
FROM products AS p
LEFT JOIN productlines AS pl
    ON p.productLine = pl.productLine;

-- question three
SELECT 
    c.customerName,
    c.contactLastName,
    c.contactFirstName,
    o.orderNumber,
    o.status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customerNumber = o.customerNumber
WHERE o.status = 'Shipped';