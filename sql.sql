-- SELECT

SELECT *
FROM hbms.bookings;

SELECT 
    booking_id,
    booking_date,
    booking_status
FROM hbms.bookings;

# PEMDAS (Parentheses, Exponent, Multiplication, Division, Addition, Subtraction)

SELECT 
    booking_id,
    booking_date,
    booking_status,
    (guests + 1) * 10 + 5 AS calculated_value
FROM hbms.bookings;

SELECT DISTINCT booking_status
FROM hbms.bookings;


-- Where

SELECT *
FROM hotels
WHERE city = 'Lahore';


-- AND OR NOT

SELECT *
FROM hotels
WHERE city = 'Lahore'
AND hotel_name = 'Nishat Lahore';

SELECT *
FROM hotels
WHERE city = 'Islamabad'
OR star_rating = 5.0;

SELECT *
FROM hotels
WHERE hotel_id > 10
AND city = 'Karachi';

SELECT *
FROM hotels
WHERE NOT city = 'Lahore';


-- LIKE

-- %

SELECT *
FROM customers
WHERE first_name LIKE 'A%';

SELECT *
FROM customers
WHERE first_name LIKE 'Ah%';

SELECT *
FROM customers
WHERE first_name LIKE '_a%';

SELECT *
FROM customers
WHERE first_name LIKE '_a%h';


-- GROUP BY

SELECT city
FROM customers
GROUP BY city;


-- AGGREGATE FUNCTIONS

SELECT *
FROM payments;

SELECT 
    payment_method,
    AVG(amount) AS average_amount,
    MAX(amount) AS maximum_amount,
    MIN(amount) AS minimum_amount,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;


-- ORDER BY

SELECT *
FROM customers
ORDER BY first_name;

SELECT *
FROM customers
ORDER BY first_name;

SELECT *
FROM customers
ORDER BY first_name DESC;

SELECT *
FROM customers
ORDER BY gender, first_name;

SELECT *
FROM customers
ORDER BY 2, 6;


-- HAVING

SELECT 
    payment_method,
    AVG(amount) AS average_amount,
    MAX(amount) AS maximum_amount,
    MIN(amount) AS minimum_amount,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method
HAVING COUNT(*) < 70;


-- LIMIT & ALIAS

SELECT *
FROM hotels
LIMIT 3;

SELECT 
    city,
    AVG(star_rating) AS average_star_rating
FROM hotels
GROUP BY city;


-- JOINS

-- INNER JOIN

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    b.booking_id,
    b.booking_date,
    b.booking_status
FROM customers c
INNER JOIN bookings b 
    ON c.customer_id = b.customer_id;


SELECT
    h.hotel_id,
    h.hotel_name,
    r.room_id,
    r.room_number,
    r.room_type,
    r.price_per_night
FROM hotels h
INNER JOIN rooms r 
    ON h.hotel_id = r.hotel_id;


SELECT
    h.hotel_id,
    h.hotel_name,
    r.review_id,
    r.rating,
    r.review_text
FROM hotels h
INNER JOIN reviews r 
    ON h.hotel_id = r.hotel_id;


-- LEFT JOIN

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    b.booking_id,
    b.booking_status
FROM customers c
LEFT JOIN bookings b
    ON c.customer_id = b.customer_id;

