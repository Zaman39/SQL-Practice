-- CTEs
WITH expensive_rooms AS (
    SELECT
        room_id,
        hotel_id,
        room_number,
        room_type,
        price_per_night
    FROM rooms
    WHERE price_per_night > 10000
)
SELECT *
FROM expensive_rooms;

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(total_amount) AS total_spent
    FROM bookings
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_spent
FROM customer_spending
WHERE total_spent > 50000;

