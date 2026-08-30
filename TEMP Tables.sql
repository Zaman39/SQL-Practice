-- TEMPORARY TABLES
CREATE TEMPORARY TABLE expensive_rooms AS
SELECT
    room_id,
    hotel_id,
    room_number,
    room_type,
    price_per_night
FROM rooms
WHERE price_per_night > 10000;

SELECT *
FROM expensive_rooms;

CREATE TEMPORARY TABLE cleaned_customers AS
SELECT
    customer_id,
    TRIM(first_name) AS first_name,
    TRIM(last_name) AS last_name,
    LOWER(TRIM(email)) AS email,
    TRIM(city) AS city,
    CASE
        WHEN LOWER(TRIM(gender)) IN ('male', 'm')
            THEN 'Male'
        WHEN LOWER(TRIM(gender)) IN ('female', 'f')
            THEN 'Female'
        ELSE 'Unknown'
    END AS gender
FROM customers;

SELECT *
FROM cleaned_customers;