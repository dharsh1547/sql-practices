-- indexes
use hospital;

select * from employees
where emp_id=5;

select * from employees
where name = "dharshini";

-- like describe
show indexes from employees;

-- creating index
create index name_idx
on employees(name);

-- deleting index
alter table employees
drop index name_idx;

-- two field indexes
create index name_manager_idx
on employees(name,manager_id);

-- faster fetching where both the criterias would be met
select * from employees
where manager_id = 1 and name = "dharshini";


