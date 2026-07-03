CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    rating DECIMAL(2,1),
    phone_number VARCHAR(15),
    opening_time TIME
);
select * from restaurants;
ALTER TABLE restaurants
ADD city VARCHAR(50);
desc restaurants;
ALTER TABLE restaurants
RENAME COLUMN phone_number TO contact_number;
desc restaurants;
