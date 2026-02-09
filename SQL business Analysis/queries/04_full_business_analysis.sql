-- Full customer order breakdown
SELECT
    customers.full_name,
    orders.order_id,
    orders.order_date,
    products.product_name,
    order_items.quantity,
    products.price,
    (order_items.quantity * products.price) AS item_revenue
FROM customers
JOIN orders
    ON customers.customer_id = orders.customer_id
JOIN order_items
    ON orders.order_id = order_items.order_id
JOIN products
    ON order_items.product_id = products.product_id
ORDER BY orders.order_date;
