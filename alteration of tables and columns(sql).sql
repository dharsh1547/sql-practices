create database supermarket;
use supermarket;

create table employees(
emp_id int,
emp_name varchar(50),
salary decimal(10,2),
join_date date
);

##rename the name of the table
rename table employees to employee;

select * from employee;

##adds new column to the table
alter table employees
add phone_number varchar(10);

##rename an existing column
alter table employees
rename column phone_number to ph_no;

##modify the datatype of the column
alter table employees
modify column emp_name varchar(100);

##to modify the column to be in as the first one
alter table employees
modify column emp_name varchar(100)
first;

##when u want to place the column after one particular column
alter table employees
modify column emp_name varchar(100)
after salary;

##for deleting one column
alter table employees
drop column emp_id;
