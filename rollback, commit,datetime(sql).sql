use supermarket;

##for removing safe updates
set sql_safe_updates=1;

##for updating null values
update employees 
set join_date = "2026-05-28"
where emp_id = 2;

update employees
set ph_number = "0123";

##setting a null value
update employees
set ph_number = null 
where emp_name = "dharshini";


select * from employees;

##delete one particular data
delete from employees
where emp_id = 5;

##autocommit
set autocommit = 0;
rollback;

##when u want to save the changes 
commit; ##u cannot rollback

update employees 
set salary = 10;

rollback;

create table timestamps(
doj date,
dateandtime datetime,
timing time);

select * from timestamps;

insert into timestamps
values (current_date(),now(),current_time);


 


