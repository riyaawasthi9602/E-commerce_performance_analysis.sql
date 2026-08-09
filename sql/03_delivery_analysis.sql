USE ecommerce_analysis;

-- 1. Total deliveries
SELECT
    COUNT(*) AS total_deliveries
FROM deliveries;


-- 2. On-time vs delayed deliveries
SELECT
    delivery_status,
    COUNT(*) AS delivery_count,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(*) FROM deliveries),
        2
    ) AS percentage
FROM deliveries
GROUP BY delivery_status
ORDER BY delivery_count DESC;


-- 3. Average delivery time
SELECT
    ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM deliveries
WHERE delivery_status <> 'Not Delivered';


-- 4. Delayed deliveries
SELECT
    COUNT(*) AS delayed_deliveries
FROM deliveries
WHERE delivery_status = 'Delayed';


-- 5. Delivery performance by month
SELECT
    DATE_FORMAT(delivery_date, '%Y-%m') AS delivery_month,
    COUNT(*) AS total_deliveries,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
    SUM(CASE
        WHEN delivery_status = 'Delayed' THEN 1
        ELSE 0
    END) AS delayed_deliveries
FROM deliveries
WHERE delivery_status <> 'Not Delivered'
GROUP BY DATE_FORMAT(delivery_date, '%Y-%m')
ORDER BY delivery_month;