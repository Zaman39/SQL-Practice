-- Unions
SELECT
    customer_id,
    first_name,
    last_name,
    city
FROM customers
WHERE city = 'Lahore'
UNION
SELECT
    customer_id,
    first_name,
    last_name,
    city
FROM customers
WHERE city = 'Karachi';


SELECT
    room_id,
    hotel_id,
    room_number,
    room_type,
    room_status
FROM rooms
WHERE room_status = 'Available'
UNION
SELECT
    room_id,
    hotel_id,
    room_number,
    room_type,
    room_status
FROM rooms
WHERE room_status = 'Reserved';


SELECT
    customer_id AS id,
    first_name AS name,
    city,
    'Customer' AS record_type
FROM customers
UNION
SELECT
    hotel_id AS id,
    hotel_name AS name,
    city,
    'Hotel' AS record_type
FROM hotels;

-- 
