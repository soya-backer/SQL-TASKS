use company_db;
--- count
select count(*) as 'total rows' from employees;
select distinct job_title from employees ;
select count(employee_id) as 'total employees' from employees;
select count(commission) from employees;
select count(*) department from employees;
select count(department_id) as 'total department' from employees;
select count(distinct manager_id) from employees;
select min(hire_date),max(hire_date) from employees;
select sum(salary) as 'total salary',
 avg(salary) as 'average salary',
max(salary) as 'highest salary',
min(salary) as 'lowest salary' from employees;
select round(avg(commission),0) from employees;

select count(*) from employees where city= 'kochi';
select count(employee_id) from employees where manager_id=4;
select count(employee_id) from employees where department_id in(20,30);
select count(employee_id) from employees where salary>100000;
select max(salary),min(salary) from employees where job_title='data analyst';

-- null values re ignored
select count(*) from employees where commission is null;

select avg(salary)  from employees where hire_date>='2020-01-01';
select count(employee_Id) as 'total employees',
sum(salary),avg(salary),max(salary),min(salary) from employees where city not in('mumbai','delhi');
 

