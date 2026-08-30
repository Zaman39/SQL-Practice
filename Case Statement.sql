-- CASE Statements
SELECT
    booking_id,
    booking_status,
    CASE
        WHEN booking_status = 'Confirmed' THEN 'Active Booking'
        WHEN booking_status = 'Checked-In' THEN 'Guest Staying'
        WHEN booking_status = 'Checked-Out' THEN 'Completed'
        WHEN booking_status = 'Cancelled' THEN 'Cancelled Booking'
        WHEN booking_status = 'Pending' THEN 'Waiting'
        ELSE 'Unknown Status'
    END AS booking_category
FROM bookings;

SELECT
    hotel_id,
    hotel_name,
    star_rating,
    CASE
        WHEN star_rating >= 5 THEN 'Luxury'
        WHEN star_rating >= 4 THEN 'Premium'
        WHEN star_rating >= 3 THEN 'Standard'
        WHEN star_rating < 3 THEN 'Budget'
        ELSE 'Unknown Rating'
    END AS hotel_category
FROM hotels;

SELECT
    room_id,
    room_number,
    price_per_night,
    CASE
        WHEN price_per_night >= 20000 THEN 'Expensive'
        WHEN price_per_night >= 10000 THEN 'Moderate'
        WHEN price_per_night > 0 THEN 'Affordable'
        ELSE 'Invalid Price'
    END AS price_category
FROM rooms;

SELECT
    hotel_name,
    star_rating,
    CASE
        WHEN star_rating >= 4 THEN 'Good'
        ELSE 'Average'
    END AS rating_category
FROM hotels;
