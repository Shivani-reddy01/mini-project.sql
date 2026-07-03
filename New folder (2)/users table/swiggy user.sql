create database swiggy;
use swiggy;
create table user(
user_id INT,
user_name VARCHAR(20),
email VARCHAR(50),
city VARCHAR(30),
wallet_balance decimal(10,2));

insert into user values(1,'shivani','shivani@gmail.com','gadwal',345567),(2,'rajesh','rajesh@gmail.com','kurnool',3546786),(3,'priya','priya@gmail.com','hyderabad',23435467),(4,'sandeep','sandeep@gmail.com','hyderabad',2435346),(5,'pooja','pooja@gmail.com','kadapa',34545657);
select * from user;
select * From users;
SET SQL_SAFE_UPDATES = 0;

update user set wallet_balance = 3567890 where user_id in (1,3);
select * from user;
update user set city = 'kurnool' where user_id = 1;
select * from user;
delete from user where user_id = 1;
select * from user;







