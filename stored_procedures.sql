-- stored_procedures.sql
-- MySQL-style example procedures (adapt to your RDBMS)

DELIMITER //
CREATE PROCEDURE get_user_order_count(IN uid INT)
BEGIN
    SELECT u.user_id, u.name, COUNT(o.order_id) AS orders_count
    FROM users u
    LEFT JOIN orders o ON u.user_id = o.user_id
    WHERE u.user_id = uid
    GROUP BY u.user_id, u.name;
END //
DELIMITER ;

-- Another procedure to insert an order (simplified)
DELIMITER //
CREATE PROCEDURE add_order(IN p_user_id INT, IN p_total REAL)
BEGIN
    INSERT INTO orders (user_id, order_date, total_amount) VALUES (p_user_id, CURRENT_DATE, p_total);
    SELECT LAST_INSERT_ID() AS new_order_id;
END //
DELIMITER ;