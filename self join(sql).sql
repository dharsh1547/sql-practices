use hospital;

select * from employees;

-- add column
alter table employees
add manager_id int;

update employees
set manager_id = 1
where emp_id = 2;

update employees
set manager_id = 1
where emp_id = 4;

update employees
set manager_id = 1
where emp_id = 6;

update employees
set manager_id = 1
where emp_id = 8;

update employees
set manager_id = 1
where emp_id = 10;

update employees
set manager_id = null
where emp_id = 1;


update employees
set manager_id = 2
where emp_id = 3;


update employees
set manager_id = 2
where emp_id = 5;


update employees
set manager_id = 2
where emp_id = 7;


update employees
set manager_id = 2
where emp_id = 9;


-- self join
select * from employees a
inner join employees b
on a.manager_id = b.emp_id;

select a.emp_id, a.name, a.salary,b.name as manager from employees a
inner join employees b
on a.manager_id = b.emp_id;

select a.emp_id, a.name, a.salary,b.name as manager from employees a
left join employees b
on a.manager_id = b.emp_id;






