-- SELECT
select * 
from hbms.bookings;

select booking_id,
booking_date,
booking_status
from hbms.bookings;

#PEMDAS (Parathesis Execute Multiply Division Addition Substraction)
select booking_id,
booking_date,
booking_status,
(guests + 1) * 10 + 5
from hbms.bookings;

select distinct booking_status
from hbms.bookings;

-- Where

select * 
from hotels
where city = 'Houston';

-- AND OR NOT
select * 
from hotels
where city = 'Houston' 
AND hotel_name = 'Metro Hotel';

select * 
from hotels
where city = 'Houston' 
OR star_rating = 5.0;

select * 
from hotels
where hotel_id > 100 
and city = 'Boston';

select * 
from hotels
where not city = 'Boston';

-- LIKE
-- % 
select * 
from customers
where first_name like 'J%';

select * 
from customers
where first_name like 'Jen%';

select * 
from customers
where first_name like '_a%';

select * 
from customers
where first_name like '_a%_h';


-- GROUP BY
select city 
from customers
group by city;

-- AGGREGATE FUNCTIONS
select * 
from payments;

select payment_method, avg(amount), max(amount), min(amount), count(*)
from payments 
group by payment_method;

-- ORDER BY
select *
from customers
order by first_name;

select *
from customers
order by first_name;

select *
from customers
order by first_name desc;

select *
from customers
order by gender,first_name;

select *
from customers
order by 2,6;

-- HAVING
select payment_method, avg(amount), max(amount), min(amount)
group by payment_method
;