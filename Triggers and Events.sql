-- Triggers and Events
CREATE TABLE customer_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    action_type VARCHAR(20),
    action_time DATETIME
);

DELIMITER //
CREATE TRIGGER after_customer_insert
AFTER INSERT ON customers
FOR EACH ROW
BEGIN
    INSERT INTO customer_log (
        customer_id,
        action_type,
        action_time
    )
    VALUES (
        NEW.customer_id,
        'ADDED',
        NOW()
    );
END //
DELIMITER ;

INSERT INTO customers (
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    city,
    gender
)
VALUES (
    301,
    'Ali',
    'Khan',
    'ali@gmail.com',
    '03001234567',
    'Lahore',
    'Male'
);

select * from customer_log;

CREATE TABLE daily_booking_summary (
    summary_id INT AUTO_INCREMENT PRIMARY KEY,
    summary_date DATE,
    total_bookings INT,
    total_revenue DECIMAL(12,2)
);

DELIMITER //
CREATE EVENT daily_booking_report
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    INSERT INTO daily_booking_summary (
        summary_date,
        total_bookings,
        total_revenue
    )
    SELECT
        CURDATE(),
        COUNT(*),
        COALESCE(SUM(total_amount), 0)
    FROM bookings;
END //
DELIMITER ;

select * from daily_booking_summary;