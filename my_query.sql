USE a2;

CREATE INDEX idx_orders_amount_date ON orders (amount, order_date);

EXPLAIN ANALYZE
WITH FilteredOrders AS (
    SELECT 
        order_id, 
        customer_id, 
        product_id, 
        amount, 
        order_date
    FROM orders FORCE INDEX (idx_orders_amount_date)
    WHERE 
        order_date >= '2024-01-01' 
        AND order_date < '2025-01-01'
        AND amount > 1500
)
SELECT 
    fo.order_id,
    c.region_id,
    p.category_id,
    fo.amount,
    fo.order_date
FROM FilteredOrders fo
JOIN customers c ON fo.customer_id = c.customer_id
JOIN products p ON fo.product_id = p.product_id
ORDER BY fo.amount DESC;