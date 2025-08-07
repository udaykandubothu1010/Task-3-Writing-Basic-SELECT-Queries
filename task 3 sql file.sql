-- 1. Select all columns from Customer table
SELECT * FROM Customer;

-- 2. Select specific columns: name and email from Customer
SELECT name, email FROM Customer;

-- 3. Use WHERE to find customers in Vijayawada
SELECT * FROM Customer
WHERE address = 'Vijayawada';

-- 4. Use AND: Customers from Vijayawada AND phone is not null
SELECT * FROM Customer
WHERE address = 'Vijayawada' AND phone IS NOT NULL;

-- 5. Use OR: Customers either from Vijayawada OR Hyderabad
SELECT * FROM Customer
WHERE address = 'Vijayawada' OR address = 'Hyderabad';

-- 6. Use LIKE: Customers whose name starts with 'U'
SELECT * FROM Customer
WHERE name LIKE 'U%';

-- 7. Use BETWEEN: Products priced between 1000 and 20000
SELECT * FROM Product
WHERE price BETWEEN 1000 AND 20000;

-- 8. ORDER BY: Products sorted by price ascending
SELECT * FROM Product
ORDER BY price ASC;

-- 9. ORDER BY: Customers sorted by name descending
SELECT * FROM Customer
ORDER BY name DESC;

-- 10. LIMIT: Show top 2 customers
SELECT * FROM Customer
LIMIT 2;

-- 11. Join Query: Get customer name and their order status
SELECT c.name AS customer_name, o.status AS order_status
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id;

-- 12. Get all orders placed after '2025-08-01'
SELECT * FROM Orders
WHERE order_date > '2025-08-01';

-- 13. Payments made through UPI
SELECT * FROM Payment
WHERE payment_method = 'UPI';

-- 14. Orders that are either 'Pending' or 'Shipped'
SELECT * FROM Orders
WHERE status = 'Pending' OR status = 'Shipped';
