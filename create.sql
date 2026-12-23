CREATE DATABASE ROUTE;
USE ROUTE;
CREATE table STUDENTS (
STUDENT_ID int,
STUDENT_NAME VARCHAR(50),
COURSE VARCHAR(30),
CITY VARCHAR(30),
COURSE_FEE DECIMAL(10,2),
JOINED_on date
);
select*from students;
describe students;
-- create table
create table courses(
course_number int,
course_name varchar(30),
trainer_name varchar(50),
duration_in_week int,
course_fee decimal(10,2),
starting_date date
);
describe courses;
insert into students (student_id,student_name,course,city,course_fee,joined_on)
values(1,'soya','excel','kozhikode',8500.00,'2026-06-01');
insert into students (student_id,Student_name,course,city,course_fee,joined_on)
values (2,'naja','tableau','kozhikode',8500.00,'2026-06-01'),
(3,'femina','sql','wayanad',8500.00,'2026-06-01'),
(4,'sonu','power bi','kozhikode',8500.00,'2026-06-01');
select student_name,course from students;
select course,student_name,city from students;
-- as
select student_name as name,course_fee as fee
from students;
select student_name as 'student name',joined_on as 'joining date'
from students;
