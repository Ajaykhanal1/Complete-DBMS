create database Modify_Table;
use Modify_Table;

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

select* from student_h;

#			Add column--helps to add age column default value 19 
Alter table student_h
add column age int not null default 19;

#			Modify column-- here age is converted into varchar 2 -only 2 element input
alter table student_h
modify age varchar(2);

#			Change column name--  Rename column name
alter table student_h
change age stu_age int;

#			Drop column -- delete column name 
alter table student_H
drop column stu_age;

#			Rename --- table name
alter table student_h
rename to student;

select * from student;


#			truncate-- For delete whole table data not table
truncate table student;

#	Q. change name to full_name 
alter table student
change name full_name varchar(50);

#	Q. delete student which marks < 80

insert into student values
(1,'Ajay','ktm',91,'A'),
(2,'Jay','pkr',79,'B'),
(3,'Khanal','ktm',89,'A'),
(4,'RAm','pkr',79,'B'),
(5,'HAri','bkt',99,'A');

delete from student
where marks<80;

select * from student ;

#	Q. Drop Column Grade
alter table student
drop column grade;

select * from student ;