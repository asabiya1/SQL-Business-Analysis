-- Product quantity sold
SELECT
    products.product_name,
    SUM(order_items.quantity) AS total_quantity_sold
FROM order_items
JOIN products
    ON order_items.product_id = products.product_id
GROUP BY products.product_name
ORDER BY total_quantity_sold DESC;

-- Product revenue
SELECT
    products.product_name,
    SUM(order_items.quantity * products.price) AS total_revenue
FROM order_items
JOIN products
    ON order_items.product_id = products.product_id
GROUP BY products.product_name
ORDER BY total_revenue DESC;
