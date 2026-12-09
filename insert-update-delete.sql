USE northwind;
-- 1. Add a new supplier.
-- INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone)
-- VALUES ('Lone Star Snacks', 'Gabriel Ponce', 'Sales Manager', '123 Main St', 'Austin', 'TX', '78701', 'USA', '(512) 555-0100');

SELECT * FROM suppliers WHERE CompanyName = 'Lone Star Snacks';

-- 2. Add a new product provided by that supplier
-- INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
-- VALUES ('Texas BBQ Chips', (SELECT SupplierID FROM suppliers WHERE CompanyName = 'Lone Star Snacks'), 2, '24 bags x 8 oz', 18.50, 40, 0, 10, 0);

-- 3. List all products and their suppliers. 
SELECT * FROM products WHERE SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier.


-- 6. Delete the new product.


-- 7. Delete the new supplier.
DELETE FROM suppliers WHERE SupplierID = 42;



-- 8. List all products.


-- 9. List all suppliers.

