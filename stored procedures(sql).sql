use hospital;

select * from employees;

-- stored procedures
delimiter //
create procedure get_employees()
begin
select * from employees;
end//
delimiter ;

call get_employees();


-- getting input 
delimiter //
create procedure get_employees_by_id(in id int)
begin
select * from employees
where emp_id = id;
end//
delimiter ;

call get_employees_by_id(3);


-- multiple inputs
delimiter //
create procedure get_employees_by_id(in id int,in age int)
begin
select * from employees
where emp_id = id and age = e_age;
end//
delimiter ;

call get_employees_by_id(3,43);

-- deleting stored procedure
drop procedure get_employees_by_id;

delimiter // 
create procedure count_emp(out e_count int)
begin
select count(name) into e_count from employees;
end//
delimiter ;

call count_emp (@e_count);
select @e_count;