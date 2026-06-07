use hospital;

select * from bills;

alter table bills
add column doctor_id int;

update bills
set doctor_id = 3
where id=3;


alter table bills
add constraint fk_doctor_id
foreign key (doctor_id) references employees (emp_id)
on delete set null;

-- on delete set null
-- deleting foreign key
alter table bills 
drop constraint fk_doctor_id;

-- on delete cascade
alter table bills 
drop constraint fk_doctor_id;

delete from employees where emp_id = 2;

select * from bills;
select * from employees;

alter table bills
add constraint fk_doctor_id
foreign key (doctor_id) references employees (emp_id)
on delete cascade;






