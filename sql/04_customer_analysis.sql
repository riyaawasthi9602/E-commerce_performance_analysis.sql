USE ecommerce_analysis;

-- 1. Customer order summary
SELECT
    customer_id,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_items,
    ROUND(SUM(quantity * unit_price), 2) AS total_spending,
    ROUND(AVG(quantity * unit_price), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY customer_id
ORDER BY total_spending DESC;


-- 2. Top 10 customers by spending
SELECT
    customer_id,
    COUNT(*) AS total_orders,
    ROUND(SUM(quantity * unit_price), 2) AS total_spending
FROM orders
WHERE order_status = 'Delivered'
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;


-- 3. Customer order status analysis
SELECT
    customer_id,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN order_status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;