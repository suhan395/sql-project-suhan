-- views_and_index.sql

-- Create a view to simplify frequent query
CREATE VIEW vw_order_summary AS
SELECT o.order_id, u.name AS customer, o.order_date,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, u.name, o.order_date;

-- Example index to speed up joins (MySQL/Postgres/SQLite support index)
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);