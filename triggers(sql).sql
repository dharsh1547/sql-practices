-- triggers

use hospital;

select * from employees;

delimiter //
create trigger before_insert 
before insert on employees
for each row 
begin
set new.salary = ifnull(new.salary,25000);
end//
delimiter ; 

insert into employees(emp_id,name,age)
values(11,"radhi",26);

-- update trigger

delimiter //
create trigger before_update
before update on employees
for each row 
begin
set new.salary = old.salary*1.10;
end//
delimiter ; 

update employees
set salary = 20000 
where emp_id =11;

delimiter //
create trigger before_delete
before delete on employees
for each row 
begin
insert into expenses
values(111,old.name,old.salary);
end//
delimiter ; 

delete from employees
where emp_id = 1;

select * from hospital.expenses;

-- after

delimiter //
create trigger after_delete
after delete on employees
for each row 
begin
insert into expenses
values(111,old.name,old.salary);
end//
delimiter ;