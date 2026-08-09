USE ecommerce_analysis;

-- 1. Overall business summary
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN order_status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        SUM(CASE
            WHEN order_status = 'Delivered'
            THEN quantity * unit_price
            ELSE 0
        END), 2
    ) AS total_revenue
FROM orders;


-- 2. Revenue by month
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(*) AS total_orders,
    ROUND(
        SUM(CASE
            WHEN order_status = 'Delivered'
            THEN quantity * unit_price
            ELSE 0
        END), 2
    ) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;


-- 3. Peak sales day
SELECT
    order_date,
    COUNT(*) AS total_orders,
    ROUND(
        SUM(CASE
            WHEN order_status = 'Delivered'
            THEN quantity * unit_price
            ELSE 0
        END), 2
    ) AS revenue
FROM orders
GROUP BY order_date
ORDER BY revenue DESC
LIMIT 10;


-- 4. Category performance
SELECT
    p.category,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS units_sold,
    ROUND(
        SUM(CASE
            WHEN o.order_status = 'Delivered'
            THEN o.quantity * o.unit_price
            ELSE 0
        END), 2
    ) AS revenue
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- 5. Delivery risk summary
SELECT
    delivery_status,
    COUNT(*) AS delivery_count,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM deliveries
GROUP BY delivery_status
ORDER BY delivery_count DESC;