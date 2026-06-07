use supermarket;

select * from transaction;
select * from customers;

insert into customers
values(6,"yuvan",21);

##join
select * from transactions 
inner join customers 
on transaction.cust_id = customers.c_id;

##when u dont want all the columns
select  t_id,amt, c_name from transactions 
inner join customers 
on transaction.cust_id = customers.c_id;

##left join
select  t_id,amt, c_name from transactions 
left join customers 
on transaction.cust_id = customers.c_id;

##right join
select  t_id,amt, c_name from transactions 
right join customers 
on transaction.cust_id = customers.c_id;