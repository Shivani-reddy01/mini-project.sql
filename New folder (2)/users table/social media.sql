create database social_media;
USE social_media;

create table  users (
username varchar(50),
email varchar(20),
password varchar(40),
phone varchar(10),
door_no varchar(15));

insert into users values('shivani','shivani@gmail.com', 'shivani1234','9014240884', '12/5');
select * from users;


