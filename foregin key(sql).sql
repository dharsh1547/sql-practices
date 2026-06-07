##foreign keys
use supermarket;

create table customers(
c_id int primary key auto_increment,
c_name varchar(40),
age int);

select * from customers;

insert into customers(c_name,age)
values ("dharshini", 19),
("balanagasudhan",55);

create table transaction(
t_id int primary key auto_increment,
amt decimal(6,2),
cust_id int,
foreign key(cust_id) references customers (c_id)
);

insert into transaction (amt,cust_id)
values(45.67,1);

insert into transaction (amt,cust_id)
values(52.63,1);

insert into transaction (amt,cust_id) ##foreign key need not be unique and can have null
values(73.73,2);

##removing foreign key
alter table transaction 
drop foreign key transaction_ibfk_1;

select * from transaction;

alter table transaction
add constraint fk_c_id
foreign key(cust_id) references customer(c_id);



