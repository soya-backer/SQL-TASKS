use company_db;
select first_name,salary,
case
when salary>=100000 then "A"
when salary>=60000 then "B"
else 'c'
end as grade from employees;

select case
when salary>=100000 then "A"
when salary>=60000 then "B"
else 'c'
end as grade,count(*) from employees group by grade;

select first_name,hire_date,
case
when year(hire_date)>= 2021 then "new"
else "experienced"
end as status from employees;

alter table employees add column  REGION varchar(10);
SELECT * FROM EMPLOYEES;

select CITY,
CASE
WHEN CITY IN('KOCHI','CHENNAI') THEN "SOUTH"
WHEN CITY IN('MUMBAI','BENGALURU','DELHI') THEN "NORTH"
END AS STATE FROM EMPLOYEES;
SET SQL_SAFE_UPDATES=0;
SELECT DISTINCT CITY FROM EMPLOYEES;
UPDATE EMPLOYEES SET REGION=
CASE
WHEN CITY IN('KOCHI','CHENNAI') THEN "SOUTH"
WHEN CITY IN('MUMBAI','BENGALURU','DELHI') THEN "NORTH"
END;
SELECT * FROM EMPLOYEES;