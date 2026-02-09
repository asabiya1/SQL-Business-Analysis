-- Total spending per customer
SELECT
    customers.full_name,
    SUM(orders.total_amount) AS total_spent
FROM customers
JOIN orders
    ON customers.customer_id = orders.customer_id
GROUP BY customers.full_name
ORDER BY total_spent DESC;
