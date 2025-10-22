use a2;

DROP INDEX idx_orders_amount_date ON orders;

EXPLAIN ANALYZE
SELECT 
    o.order_id,
    c.region_id,
    p.category_id,
    o.amount,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2024
  AND o.amount > 1500
ORDER BY o.amount DESC;
