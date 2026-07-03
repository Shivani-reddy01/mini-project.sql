create database quickbite;
use quickbite;
create table users(
user_id INT,
user_name VARCHAR(50),
email VARCHAR(100),
city VARCHAR(50)
);
select * from users;

alter table users add mobile_number VARCHAR(15);
describe users;
alter table users add wallet_balance DECIMAL(10,2);
desc users;
alter table users add wallet_balance DECIMAL(10,2);
desc users;
alter table users modify user_name VARCHAR(100);
desc users;
alter table users rename column mobile_number to phone_number;
desc users;
alter table users drop column city;
desc users;
rename table users to customers;
show TABLES;
