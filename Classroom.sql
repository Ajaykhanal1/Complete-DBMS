create database college;
# drop database college-- this delete database
# create database if not exits college
#drop database if exits college

use college;

create table student(
id int primary key,
name varchar(50),
age int not null
);

insert into student values(1,"Ajay",21);
insert into student values(2,"khanal",22);

select * from student;
# Helps to print table name student

show databases;
#--Helps to show database in this folder --

show tables;
# helps to show which which table our database have

drop table student;

create table class(
Roll_NO int primary key,
Name varchar(50)
);

select * from class;
# helps to display all data from class table;

insert into class values(1,"Ajay");
insert into class values(2,"khanal");

# question
create database XYZ;
use XYZ;
create table employee_info(
id int primary key,
name varchar(40),
salary int not null
);

insert into employee_info values(1,"adam",25000);
insert into employee_info values(2,"bob",30000);
insert into employee_info values(3,"casey",50000);
insert into employee_info values(4,"asey",44000);

select * from employee_info;
