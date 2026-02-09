-- View all customers
SELECT * FROM customers;

-- Customers from Ghana
SELECT full_name, email
FROM customers
WHERE country = 'Ghana';

-- Top 3 highest orders
SELECT order_id, total_amount
FROM orders
ORDER BY total_amount DESC
LIMIT 3;

