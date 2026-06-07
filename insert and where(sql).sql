insert into employees(emp_id , emp_name, salary)
values 
(1, "dharshini", 50000.00,"2007-04-15","1234567890"),
(2, "dharshan", 40000.00,"2007-05-20","1234767890"),
(3, "priya", 30000.00,"2007-05-10","1234583890");

##when u need 2 particular column in the output
select emp_name, salary from employees;

##when u want to change a column name only in output
select emp_name as name, salary as sal from employees;

##when u want particular data
select * from employees where emp_id = 2;

select * from employees where emp_name = "dharshini";

##when u need 2 columns with conditions
select emp_name, salary from employees where emp_name = "dharshini";

select * from employees where salary > 30000;

select * from employees where join_date is null;

select * from employees where join_date is not null;

#operations with join date
select * from employees where join_date > "2007-04-15";


