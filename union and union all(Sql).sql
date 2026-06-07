use hospital;

create table bills(
id int primary key auto_increment,
name varchar(30),
amount int
);

select * from bills;

insert into bills(name,amount)
values ("dharshini",6500),
("reena",2500),
("siva",1900);

create table expenses(
id int primary key auto_increment,
name varchar(30),
amount int);

insert into expenses(name ,amount)
values("salary",150000),
("supplies",100000),
("electricity",300000);

-- can be done with same number of columns 
select * from bills
union
select * from expenses;

-- throws error 
select * from employees
union
select * from expenses;
-- difference in number of columns

select name, salary  from employees
union
select name,amount from expenses;

update bills 
set amount = 1500000
where id = 1;

select * from bills;

select name, salary  from employees
union all
select name,amount from expenses;
