-- String Functions
SELECT
    customer_id,
    first_name,
    LENGTH(first_name) AS name_length
FROM customers;

SELECT
    customer_id,
    first_name,
    UPPER(first_name) AS uppercase_name
FROM customers;

SELECT
    customer_id,
    email,
    LOWER(email) AS cleaned_email
FROM customers;
-- TRIM RTRIM LTRIM
SELECT
    customer_id,
    first_name,
    TRIM(first_name) AS cleaned_first_name
FROM customers;

SELECT
    customer_id,
    first_name,
    LEFT(first_name, 3) AS first_three_characters
FROM customers;

SELECT
    customer_id,
    phone,
    RIGHT(phone, 7) AS last_four_digits
FROM customers;

SELECT
    customer_id,
    first_name,
    SUBSTRING(first_name, 1, 3) AS short_name
FROM customers;

SELECT
    customer_id,
    phone,
    REPLACE(phone, '-', '') AS cleaned_phone
FROM customers;

SELECT
    customer_id,
    email,
    LOCATE('@', email) AS at_position
FROM customers;

SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;