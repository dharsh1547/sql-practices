-- views
use hospital;

select * from employees;

-- when u want particular details
select name, salary from employees;

-- create view
create view employees_salary as
select name, salary from employees;

-- query view
select * from employees_salary
order by salary;
-- no inconsistency since it has no data for itself(auto-updation)


-- delete view
drop view employee_salary;