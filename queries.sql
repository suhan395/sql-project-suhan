-- queries.sql
-- Example queries demonstrating key SQL skills

-- 1. Basic SELECT with WHERE
SELECT * FROM users WHERE city = 'Bhubaneswar';

-- 2. JOIN: Orders with user and order items aggregated
SELECT o.order_id, u.name AS customer, o.order_date,
       SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, u.name, o.order_date;

-- 3. INNER JOIN with product details
SELECT o.order_id, p.name AS product_name, oi.quantity, oi.unit_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.user_id = 1;

-- 4. Aggregation and HAVING
SELECT p.category, COUNT(*) AS items_sold, SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
HAVING SUM(oi.quantity) > 1;

-- 5. Subquery: Users who placed orders above avg order total
SELECT DISTINCT u.user_id, u.name
FROM users u
WHERE u.user_id IN (
    SELECT o.user_id FROM orders o
    WHERE o.total_amount > (SELECT AVG(total_amount) FROM orders)
);

-- 6. Window function (if supported - SQLite needs version 3.25+)
SELECT
  o.order_id, o.user_id, o.total_amount,
  RANK() OVER (ORDER BY o.total_amount DESC) as order_rank
FROM orders o;

-- 7. View creation (example in views_and_index.sql)
-- 8. Use of subquery in SELECT
SELECT u.name,
       (SELECT COUNT(*) FROM orders o WHERE o.user_id = u.user_id) AS orders_count
FROM users u;