use company_db;
-- who has hired on the earliest hire date?
select first_name,hire_date from employees where hire_date = (select min(hire_date) from employees);

select first_name,salary from employees where salary< (select avg(salary) from employees);
select avg(salary) from employees;

select first_name,salary from employees where salary>(select salary from employees where first_name='anita');

select first_name,department_id from employees where department_id= (select department_id from employees where first_name='rohit');
select first_name,salary, salary-(select avg(salary) from employees) as difference from employees;
select* from monthly_sales;

select sale_month,amount from monthly_sales where amount>(select avg(amount) from monthly_sales);
select * from departments;
select * from employees;

select department_name from departments where location='kochi';



select first_name,salary from employees where salary>(select avg(salary) from employees);
select first_name,hire_date from employees where hire_date=(select max(hire_date) from employees);

select first_name,city from employees where city=(select city from employees where first_name='priya');
select* from departments;
select department_id,first_name from employees where department_id in(select department_id from departments where location='kochi');
select* from monthly_sales;
select employee_id from monthly_sales;
select first_name,job_title from employees where employee_id in(select employee_id from monthly_sales);
select department_id from employees where department_id is not null;
select department_name,department_id from departments where department_id not in (select department_id from employees where department_id is not null);
select * from employees;
select first_name from employees where employee_id not in (select manager_id from employees where manager_id is not null);
select first_name,salary from employees where salary > any (select salary from employees where department_id=10);
select first_name,salary from employees where salary > all (select salary from employees where department_id=10);
select * from departments;
select first_name,salary from employees where salary > all(select salary from employees where department_id=50); 

select department_name from departments where department_id in (select department_id from employees where salary>100000);
