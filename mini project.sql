create database company_management;
use company_management;
create table departments(
dept_id int primary key,
dept_name varchar(50) unique,
location varchar(50) default 'Hyderabad');
create table employees(
emp_id int primary key,
emp_name varchar(50) unique,
email varchar(100) not null,
age int check(age>=18),
salary decimal(10,2),
city varchar(50) default 'Hyderabad',
dept_id int,
joining_date date);
desc departments;
desc employees;
insert into departments values
(101,'IT','hyderabad'),
(102,'finance','banglore'),
(103,'Hr','vizag'),
(104,'Marketing','kurnoo'),
(105,'Operations','chennai');
select * from departments;
insert into employees values
(01,'shivani','shivani@gmail.com',20,450000,'kurnool',101,'2025-02-10'),
(02,'nandini','nandini@gmail.com',19,560000,'hyderabad',102,'2025-03-21'),
(03,'pallavi','pallavi@gmail.com',21,230000,'bangalore',103,'2025-01-24'),
(04,'swathi','swathi@gmail.com',24,320000,'chennai',104,'2025-01-27'),
(05,'anusha','anusha@gmail.com',26,480000,'warangal',105,'2025-01-28'),
(06,'vaishnavi','vaishnavi@gmail.com',18,520000,'gadwal',106,'2025-02-28'),
(07,'akhila','akhila@gmail.com',32,780000,'vizag',107,'2025-01-15'),
(08,'jagadeesh','jagadeesh@gmail.com',25,670000,'vijayawada',108,'2024-01-28'),
(09,'rajesh','rajesh@gmail.com',27,430000,'amalapuram',109,'2025-04-28'),
(10,'sandeep','sandeep@gmail.com',21,680000,'maharashtra',110,'2025-01-16'),
(11,'uday','uday@gmail.com',25,340000,'pune',111,'2026-03-28'),
(12,'prasanna','prasanna@gmail.com',26,300000,'kakinada',112,'2023-01-28'),
(13,'anjali','anjali@gmail.com',NULL,670000,'gujarat',113,'2025-05-28'),
(14,'srija','srija@gmail.com',26,465000,NULL,114,'2024-06-09'),
(15,'siri','siri@gmail.com',20,445000,'panjab',115,'2025-01-18'),
(16,'greeshma','greeshma@gmail.com',21,690000,'kolkata',116,'2025-04-28'),
(17,'chinnari','chinnari@gmail.com',19,970000,'ongole',117,'2025-01-16'),
(18,'bablu','bablu@gmail.com',19,560000,'nagarkurnool',118,'2025-08-08'),
(19,'daya','daya@gmail.com',25,870000,'karnataka',119,'2025-07-02'),
(20,'priya','priya@gmail.com',22,200000,'godavari',120,'2025-06-28');
select * from employees;
select emp_name,salary from employees;
select * from employees where city = 'hyderabad';
select * from employees where salary > 50000;
select * from departments where dept_name = 'IT';
select * from employees where city = 'hyderabad' having salary > 50000;
select * from departments where dept_name in('Hr','Finance');
select * from employees where city <> 'bangalore';
select * from employees order by emp_name asc;
select * from employees order by emp_name desc;
select * from employees where city in('hyderabad','bangalore','chennai');
select * from employees where salary between '40000' and '70000';
select * from employees order by salary asc;
select * from employees order by salary desc;
select * from employees order by city , salary;
select count(*) from employees;
select sum(salary) from employees;
select sum(salary)/count(*) from employees;
select dept_id,count(*) from employees group by dept_id;
select dept_id , sum(salary)/count(*) from employees group by dept_id;
select dept_id , max(salary) from employees group by dept_id;
select city , sum(salary) from employees group by city;
select dept_id,count(*) from employees group by dept_id having count(*)>3;
select dept_id, sum(salary)/count(*) from employees group by dept_id having count(*) < 50000;
select city,count(*) from employees group by city having count(*) > 2;
create index index_emp_name on employees(emp_name);
create index index_email on employees(email);
show indexes from employees;
create user 'hr_user'@'localhost' identified by 'hr@123';
Grant select on company_management.employees to 'hr_user'@'localhost';
Grant update on company_management.employees to 'hr_user'@'localhost';
create user 'viewer_user'@'localhost' identified by 'viewer@12';
Grant select on company_management.employees to 'viewer_user'@'localhost';
show grants;



select dept_id, avg(salary) from employees group by dept_id;
select city,sum(salary) from employees group by city;
select dept_id, sum(salary) from employees group by dept_id having sum(salary) > 200000;

SELECT dept_id,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employees GROUP BY dept_id;


