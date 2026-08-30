-- SUB Queries
SELECT
    hotel_id,
    hotel_name,
    city,
    star_rating
FROM hotels
WHERE star_rating > (
    SELECT AVG(star_rating)
    FROM hotels
);

SELECT
    customer_id,
    first_name,
    last_name,
    city
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM bookings
);

SELECT
    hotel_id,
    hotel_name,
    city
FROM hotels
WHERE hotel_id IN (
    SELECT hotel_id
    FROM bookings
);

