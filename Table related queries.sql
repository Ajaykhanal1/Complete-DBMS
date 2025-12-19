create database table_related_queries;
use table_related_queries;

create table student_h (
roll_no int primary key ,
name varchar(50),
address varchar(60) not null,
marks int,
grade varchar(60) not null 
);

insert into student_h values
(1,'Ajay','ktm',91,'A'),
(2,'Jay','pkr',79,'B'),
(3,'Khanal','ktm',89,'A'),
(4,'RAm','pkr',79,'B'),
(5,'HAri','bkt',99,'A');

set sql_safe_updates = 0;

update student_h
set grade="A+"
where marks between 90 and 100;

select * from student_h;

update student_h
set marks=marks+1;
select * from student_h;

delete from student_h
where marks <80;