USE northwind;
-- 1. What is the name of the table that holds the items Northwind sells?
SELECT * FROM products;

-- 2. Write a query to list the product id, product name, and unit price of every
-- product.
SELECT ProductID, ProductName, UnitPrice
FROM products;

-- 3. Write a query to list the product id, product name, and unit price of every
-- product. Except this time, sort them in ascending order by price.
SELECT ProductID, ProductName, UnitPrice
FROM products
ORDER BY UnitPrice ASC;

-- 4. What are the products that we carry where the unit price is $7.50 or less?
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE UnitPrice BETWEEN 0 AND 7.50;

-- 5. What are the products that we carry where we have at least 100 units on hand?
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock
AND UnitsInStock<=100;

-- Order them in descending order by price.
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock
AND UnitsInStock<=100
ORDER BY UnitsInStock DESC;

-- 6. What are the products that we carry where we have at least 100 units on hand?
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock
AND UnitsInStock<=100;

-- Order them in descending order by price. If two or more have the same price, list
-- those in ascending order by product name.
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock BETWEEN 0 AND 100
ORDER BY UnitsInStock DESC, ProductName ASC;

-- 7. What are the products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT ProductName, ProductID, UnitsInStock, UnitsOnOrder
FROM products
WHERE Discontinued = 0
AND UnitsInStock = 0
AND UnitsOnOrder >= 1
ORDER BY ProductName;
-- WHERE Discontinued
-- AND Discontinued = 1;

-- 8. What is the name of the table that holds the types (categories) of the items
-- Northwind sells?
SELECT * FROM categories;

-- 9. Write a query that lists all of the columns and all the rows of the categories table.
-- What is the category id of seafood?
SELECT * FROM categories
WHERE CategoryID = '8';

-- 10.Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.
SELECT * FROM products
WHERE CategoryID = '8';

-- 11.What are the first and last names of all of the Northwind employees?
SELECT LastName, FirstName
FROM employees;

-- 12.What employees have "manager" in their titles?
SELECT * FROM employees
WHERE Title LIKE '%manager';

-- 13.List the distinct job titles in employees.
SELECT LastName, FirstName, Title
FROM employees;

-- 14.What employees have a salary that is between $2000 and $2500?
SELECT LastName, FirstName, Title, Salary
FROM employees
WHERE Salary BETWEEN 2000 AND 2500;

-- 15.List all the information about all of Northwind's suppliers.
SELECT * FROM suppliers;

-- 16.Examine the Products table. How do you know what supplier supplies each
-- product? Write a query to list all the items that "Tokyo Traders" supplies to
-- Northwind
SELECT * FROM products
WHERE SupplierID = '4';

