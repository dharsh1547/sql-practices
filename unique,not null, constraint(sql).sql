use supermarket;

create table products(
p_id int,
p_name varchar(30) unique,  ##unique constraint
price decimal(6,2)
);

select * from products;

insert into products
values (1,"rice",300.45);

insert into products
values (2,"rice",350.45);

##unique constraint
alter table products
add constraint unique(p_name);

create table products(
p_id int,
p_name varchar(30) not null,  ##will not allow null values
price decimal(6,2)
);
## " " values will be allowed but not null values

##for adding not null constraint in an existing table 
alter table products
modify p_name varchar(30) not null;

##check constraint
create table products(
p_id int,
p_name varchar(30) ,  
price decimal(6,2)
constraint check_price check(price <=400)
);

insert into products
values(1,"boost",500.50); ##this values wont be added since it violates the constraint

insert into products
values(1,"boost",200.50); ##this values will be added since it satisfis the constraint


##used to remove the particular constraint
alter table products drop constraint check_price;

##adding constraint to an existing table
alter table products
add constraint check_price check(price <=400);

##default constraint
create table products(
p_id int,
p_name varchar(30), 
price decimal(6,2) default 10
);

insert into products(p_id,p_name)  ##values will be added with 10 in null places
values
(1,"rice");

##in existing table
create table products(
p_id int,
p_name varchar(30), 
price decimal(6,2) 
);

alter table products
alter price set default 10;










