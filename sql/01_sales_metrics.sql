USE ecommerce_analysis;

-- 1. Total orders
SELECT
    COUNT(*) AS total_orders
FROM orders;

-- 2. Total revenue from delivered orders
SELECT
    ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM orders
WHERE order_status = 'Delivered';

-- 3. Average order value
SELECT
    ROUND(AVG(quantity * unit_price), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered';

-- 4. Cancelled orders
SELECT
    COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';

-- 5. Cancellation rate
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS cancellation_rate_percentage
FROM orders;