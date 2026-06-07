create database hospital;

use hospital;

create table employees(
emp_id int primary key auto_increment,
name varchar(20) not null,
age int not null,
salary int not null);

select * from employees;

describe employees;

insert into employees(name,age,salary)
values("dharshini",30,60000),
("dharshan",40,70000),
("divya",34,80000),
("priya",38,90000),
("harini",36,50000)
;


##count
select count(name) as no_of_persons from employees
where age > 30;


#maximum value
select max(salary) as high_salary from employees
where age<35;


##minimum value
select min(age) as youngest from employees;


##total
select sum(salary) as total_sal from employees;

##average values
select avg(age) as average from employees;

##concatenation
select concat(name,emp_id) as user_name from employees;
select concat(name,"-",emp_id) as user_name from employees;

##and
select * from employees
where age >30 and salary<70000;

##or 
select * from employees
where age >30 or salary<70000;

##not
select * from employees
where not age = 30;

##between
select * from employees
where age between 31 and 50;

##in
select * from employees
where age in(36,38);





