use hospital;

select * from employees;

select * from employees
order by name;

##descending   ##asc-ascending(optional)
select * from employees
order by name desc;

##sorted by asc and joining date
select * from employees
order by join_date;

##second option
select * from employees
order by join_date desc,name;

##category
select * from employees
order by salary, join_date desc;

select * from employees;

##setting limit
select * from employees
limit 3;

##offset limit
select * from employees
limit 2,4;
-- first offset, second limit














