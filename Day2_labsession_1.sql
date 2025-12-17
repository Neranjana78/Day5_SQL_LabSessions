CREATE DATABASE funcDB;
USE funcDB;
 
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    join_date DATE,
    dept VARCHAR(20)
);
 
INSERT INTO employees VALUES
(1, 'Amit', 30000, '2021-05-10', 'HR'),
(2, 'Ravi', 50000, '2020-03-15', 'IT'),
(3, 'Neha', 70000, '2019-07-20', 'Finance'),
(4, 'Meena', 60000, '2022-01-12', 'IT');

-- Scalar functions
select upper(emp_name) from employees;
select emp_name, length(emp_name) from employees;
select curdate();
select emp_name, timestampdiff(year, join_date, curdate()) as total_years_of_experience;

-- Aggregate functions
select count(*) from employees;
select avg(salary) from employees;
select dept, sum(salary) as total_salary from employees group by dept;
select max(salary) from employees where dept="IT";

-- Expressions and Case
select emp_name, salary,
case
   when salary >= 60000 then "high"
   when salary between 20000 and 60000 then "medium"
   else "low"
end as salary_status
from employees;

alter table employees add bonus decimal(10,2);
update employees
set bonus =
case
    when salary >= 60000 then salary*0.10
    else salary*0.05
end ;
select * from employees;
