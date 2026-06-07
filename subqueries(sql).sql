use hospital;

-- fetching columns
select name, emp_id, salary from employees
where salary > 70000;

-- calculating average
select avg(salary) from employees;

-- subquery
select name, emp_id, salary from employees
where salary > (select avg(salary) from employees);

select name,salary from employees
where manager_id = (select emp_id from employees
where name ="dharshini");

select emp_id from employees
where name ="dharshini" or name = "dharshan";

select * from employees
manager_id in
(select emp_id from employees where name = "dharshini" or name = "dharshini";