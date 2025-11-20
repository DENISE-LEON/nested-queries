USE northwind;

-- Number 1
SELECT ProductName, UnitPrice FROM Products
WHERE UnitPrice = (select Max(UnitPrice) from Products);

-- Number 2
-- nested query
SELECT orderID, shipName, shipAddress FROM ORDERS
WHERE shipVia = (SELECT shipperID from Shippers WHERE companyName = 'Federal Shipping');

-- using join
SELECT orderID, shipName, companyName FROM ORDERS o
JOIN Shippers s ON o.shipVia = s.shipperID 
WHERE comppanyName = "Federal Shipping";

-- Number 3

-- using join
SELECT orderID
FROM Products p
JOIN `Order Details` o ON p.ProductID = o.ProductID
WHERE p.ProductName = "Sasquatch Ale";

-- using nested query
SElECT orderID
FROM `Order Details`
WHERE ProductID = (
SELECT ProductID
FROM Products 
WHERE ProductName= "Sasquatch Ale");

-- Number 4
SELECT *
FROM employees;
-- using nested query
SELECT firstName, LastName
FROM employees
WHERE employeeID = (
SELECT employeeID 
FROM orders 
WHERE 
orderID = 10266
);

-- using join
SELECT firstName, lastName
FROM employees e
JOIN orders o ON e.employeeID = o.employeeID
WHERE
orderID = 10266;

-- Question 5
SELECT *
FROM orders;

SELECT * 
FROM customers;

-- using nested query
SELECT companyName
FROM customers 
WHERE customerID = (
SELECT customerID
FROM orders
WHERE orderID = 10266
);



-- using join
SELECT companyName
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
WHERE orderID = 10266;



