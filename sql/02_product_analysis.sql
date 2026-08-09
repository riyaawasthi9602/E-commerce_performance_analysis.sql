USE ecommerce_analysis;

-- 1. Sales by product
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * o.unit_price), 2) AS revenue
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY revenue DESC;


-- 2. Sales by category
SELECT
    p.category,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * o.unit_price), 2) AS revenue
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;


-- 3. Top 10 products by revenue
SELECT
    p.product_name,
    p.category,
    ROUND(SUM(o.quantity * o.unit_price), 2) AS revenue
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY revenue DESC
LIMIT 10;