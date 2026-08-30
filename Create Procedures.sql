-- Stored Procedures
DELIMITER //
CREATE PROCEDURE show_bookings()
BEGIN
    SELECT *
    FROM bookings;
END //
DELIMITER ;

CALL show_bookings();

DELIMITER //
CREATE PROCEDURE hbms_summary()
BEGIN
    -- Query 1: Display customer information
    SELECT
        customer_id,
        first_name,
        last_name,
        city
    FROM customers
    ORDER BY first_name;
    -- Query 2: Display hotel information
    SELECT
        hotel_id,
        hotel_name,
        city,
        star_rating
    FROM hotels
    ORDER BY star_rating DESC;
END //
DELIMITER ;

CALL hbms_summary();


DELIMITER //
CREATE PROCEDURE check_room_price(
    IN room_price DECIMAL(10,2)
)
BEGIN
    IF room_price >= 20000 THEN
        SELECT 'Expensive Room' AS price_category;
    ELSEIF room_price >= 10000 THEN
        SELECT 'Moderate Room' AS price_category;
    ELSEIF room_price > 0 THEN
        SELECT 'Affordable Room' AS price_category;
    ELSE
        SELECT 'Invalid Price' AS price_category;
    END IF;
END //
DELIMITER ;

CALL check_room_price(1000);