-- like%
use company_db;
select first_name, last_name from employees
where first_name like 'm%';

select first_name, last_name from employees
where first_name like '%a';

select distinct job_title from employees where job_title like 'hr%';
select  job_title from employees where job_title like '%manager';
select distinct city from employees where city like '%e%';
select last_name from employees where last_name like'___';
select first_name from employees where first_name like 'a___';
select first_name from employees where first_name like'_r%';
select first_name from employees where first_name like'%r_';
select first_name from employees where first_name like's___a';

-- Not Like
select email from employees where email not like'a%';
select first_name,commission from employees where commission is null;
select first_name,commission from employees where commission is not null;
select*  from employees where department_id is null;
select first_name,salary from employees order by salary;
select first_name,salary from employees order by salary desc;
select * from employees order by city asc;
select distinct job_title from employees order by job_title asc;
select first_name,city,salary from employees order by city, salary desc;
select department_id, hire_date from employees order by department_id,hire_date desc;
select first_name,city from employees where city='kochi' order by salary asc;

-- limit
select first_name,salary from employees order by salary desc limit 10;
select first_name from employees order by hire_date  limit 1;
select first_name , email from employees order by hire_date desc  limit 5 ;
select* from employees;
select first_name,salary  from employees  where city='chennai' order by salary desc limit 1;
select* from employees limit 5,1;
select* from employees order by salary limit 1,1;
select* from employees where department_id=40
  order by salary desc limit 3,1;



