-- select * from student;
-- delete from student
-- where s_id = 100;

create database Cl_View;
use Cl_View;
create table student (
roll_no int primary key ,
name varchar(50),
address varchar(60) not null,
marks int,
grade varchar(60) not null 
);
insert into student values
(1,'Ajay','ktm',91,'A'),
(2,'Jay','pkr',79,'B'),
(3,'Khanal','ktm',89,'A'),
(4,'RAm','pkr',79,'B'),
(5,'HAri','bkt',99,'A');

create view Zen_Z as
select roll_no, name
from student
where roll_no % 2=0 and name like  '%a';

select * from Zen_Z;


