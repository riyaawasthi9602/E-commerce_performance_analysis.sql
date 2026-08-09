CREATE DATABASE IF NOT EXISTS ecommerce_analysis;

USE ecommerce_analysis;

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    INDEX idx_orders_product (product_id),
    INDEX idx_orders_date (order_date),
    INDEX idx_orders_customer (customer_id)
);

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    delivery_date DATE,
    delivery_status VARCHAR(30),
    delivery_days INT,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    INDEX idx_delivery_order (order_id),
    INDEX idx_delivery_date (delivery_date)
);