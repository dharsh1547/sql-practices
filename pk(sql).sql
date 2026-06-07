use supermarket;
create table transactions(
t_id int primary key,
amount decimal(6,2)
);

select * from transactions;

##checking uniqueness of primary key
insert into transactions
values(1,40.5);

insert into transactions
values(1,30.5);  ##throws error

insert into transactions
values(null,30.5);  ##error

insert into transactions
values(30.5); ##error

##primary key in existing table
create table transactions(
t_id int,
amount decimal(6,2)
);

alter table transactions
add constraint primary key(t_id);

##autoincrement 
create table transactions(
t_id int primary key auto_increment,
amount decimal(6,2)
);

##existing table 
alter table transactions
add constraint primary key(t_id);

alter table transactions
modify t_id int auto_increment;

##customising ur auto increment
alter table transactions
auto_increment = 200;









