-- data.sql
-- Insert sample data

INSERT INTO users (user_id, name, email, city) VALUES
(1, 'Amit Kumar', 'amit@example.com', 'Bhubaneswar'),
(2, 'Priya Singh', 'priya@example.com', 'Bangalore'),
(3, 'Rahul Das', 'rahul@example.com', 'Kolkata');

INSERT INTO products (product_id, name, category, price) VALUES
(1, 'Wireless Mouse', 'Electronics', 699.00),
(2, 'Mechanical Keyboard', 'Electronics', 2499.00),
(3, 'Water Bottle', 'Home', 199.00),
(4, 'Notebook', 'Stationery', 49.00),
(5, 'USB Cable', 'Electronics', 149.00);

INSERT INTO orders (order_id, user_id, order_date, total_amount) VALUES
(101, 1, '2025-10-01', 3197.00),
(102, 2, '2025-10-03', 248.00),
(103, 1, '2025-10-05', 898.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1001, 101, 1, 1, 699.00),
(1002, 101, 2, 1, 2499.00),
(1003, 102, 4, 2, 49.00),
(1004, 103, 3, 2, 199.00),
(1005, 103, 5, 1, 149.00);