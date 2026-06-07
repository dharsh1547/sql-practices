use hospital;

select * from employees;

alter table employees
add join_date date;

update employees
set join_date = "2026-01-23"
where emp_id= 5;

##when u want datas based on variables
##to get datas based on last letter
select * from employees
where name like "i%";

##datas with first letter
select * from employees
where name like "%i";

##with dates
select * from employees
where name like "2023%";

select * from employees
where name like "_harshini%";

select * from employees
where join_date like "____-23";

##u have second letter
select * from employees
where name like "_u%";

select * from employees
where join_date like "____-04%";














