create database foreign_key;
use foreign_key;

create table dept(
id int primary key,
name varchar(80) not null
);

create table teacher(
id int primary key,
name varchar(90) not null,
dept_id int ,
foreign key (dept_id) references dept(id)
on delete cascade
on update cascade
);

insert into dept values(101,"BCA");
