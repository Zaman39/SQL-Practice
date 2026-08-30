CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(150),
    city VARCHAR(100),
    country VARCHAR(100),
    hotel_type VARCHAR(50),
    star_rating DECIMAL(2,1),
    contact_number VARCHAR(30),
    email VARCHAR(150),
    address VARCHAR(255),
    check_in_time TIME,
    check_out_time TIME
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150),
    phone VARCHAR(30),
    gender VARCHAR(20),
    city VARCHAR(100),
    country VARCHAR(100),
    date_of_birth DATE,
    registration_date DATE
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_number VARCHAR(20),
    room_type VARCHAR(50),
    bed_type VARCHAR(50),
    capacity INT,
    price_per_night DECIMAL(10,2),
    room_status VARCHAR(30),
    floor_number INT,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    hotel_id INT,
    room_id INT,
    booking_date DATE,
    check_in_date DATE,
    check_out_date DATE,
    guests INT,
    nights INT,
    booking_source VARCHAR(50),
    booking_status VARCHAR(30),
    payment_method VARCHAR(50),
    total_amount DECIMAL(12,2),
    discount DECIMAL(10,2),
    special_request VARCHAR(255),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    payment_date DATE,
    amount DECIMAL(12,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    transaction_id VARCHAR(100),
    currency VARCHAR(10),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    booking_id INT,
    customer_id INT,
    hotel_id INT,
    review_date DATE,
    rating DECIMAL(2,1),
    cleanliness_rating INT,
    service_rating INT,
    location_rating INT,
    value_rating INT,
    review_text TEXT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

CREATE TABLE cancellations (
    cancellation_id INT PRIMARY KEY,
    booking_id INT,
    cancellation_date DATE,
    cancellation_reason VARCHAR(255),
    refund_amount DECIMAL(12,2),
    refund_status VARCHAR(30),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);