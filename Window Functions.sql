-- Window Functions
SELECT
    booking_id,
    customer_id,
    hotel_id,
    booking_date,
    booking_status,
    ROW_NUMBER() OVER (
        ORDER BY booking_date
    ) AS booking_number
FROM bookings;



SELECT
    hotel_id,
    hotel_name,
    city,
    star_rating,
    RANK() OVER (
        ORDER BY star_rating DESC
    ) AS hotel_rank
FROM hotels;

SELECT
    hotel_id,
    hotel_name,
    city,
    star_rating,
    DENSE_RANK() OVER (
        ORDER BY star_rating DESC
    ) AS hotel_rank
FROM hotels;

SELECT
    booking_id,
    customer_id,
    booking_date,
    total_amount,
    LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY booking_date
    ) AS previous_booking_amount
FROM bookings;

SELECT
    booking_id,
    customer_id,
    booking_date,
    total_amount,
    LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY booking_date
    ) AS previous_amount,
    
    total_amount -
    LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY booking_date
    ) AS amount_difference

FROM bookings;

SELECT
    booking_id,
    customer_id,
    booking_date,
    LEAD(booking_date) OVER (
        PARTITION BY customer_id
        ORDER BY booking_date
    ) AS next_booking_date
FROM bookings;

SELECT *
FROM (
    SELECT
        room_id,
        hotel_id,
        room_number,
        room_type,
        price_per_night,
        ROW_NUMBER() OVER (
            PARTITION BY hotel_id
            ORDER BY price_per_night DESC
        ) AS price_rank
    FROM rooms
) AS ranked_rooms
WHERE price_rank <= 3;