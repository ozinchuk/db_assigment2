CREATE DATABASE a2;
USE a2;

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    region_id INT
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    category_id INT
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT,
    product_id BIGINT,
    amount DECIMAL(10,2),
    order_date DATE
);

