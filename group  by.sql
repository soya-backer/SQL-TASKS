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

-- group by
-- how many employees are there in each city
select city, count(*) as employee_count from employees group by city;
-- department wise total and average salary
select department_id, sum(salary) as total_salary,avg(salary) as average_salary from employees group by department_id;
-- highest and lowest salary in each deprtment
select department_id, min(salary) as minsa, max(salary) as mxsa from employees group by department_id;
-- total no of employees in each city-department combination
select city,department_id, count(employee_id) as total_employee from employees group by department_id,city;
-- how many employees with atleast 50k salary in each city
select city, count(*) as no_of_employees from employees where salary>50000 group by city;
-- city wise avg salary who joined after 2020
select city ,avg(salary) as avg_salary from employees where hire_date>='2020-01-01' group by city;
-- top 3 cities with highest total salary
select city, sum(salary) as totsa from employees group by city order by totsa  desc limit 3;
-- top 2 department with highest avg salary
select department_id, avg(salary) as avsa from employees group by department_id order by avsa desc limit 2; 
-- display cities with atleast 5 employees
select city , count(*) as coemp from employees group by city having count(*) >=5;
-- show deppt with min 70k avg sal
select department_id, avg(salary) as avgsa from employees group by department_id having avg(salary)>=70000;
-- how many employees are works in 40th dept
select department_id , count(*) as 40th_dept from employees where department_id=40 group by department_id;
-- city wise avg salary and employees count who joined before 2020
select city, avg(salary) as avgsa, count(*) from employees where hire_date<'2020-01-01' group by city;
-- which city has least no of employees
select city, count(*) as cico from employees group by city order by count(*) asc limit 1;
select department_id, avg(salary)  from employees group by  department_id order by avg(salary) asc limit 1;
