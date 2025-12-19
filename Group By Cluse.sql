create database students;
use students;
create table student (
roll_no int primary key ,
name varchar(50),
address varchar(60) not null,
marks int,
grade varchar(60) not null 
);

insert into student values
(1,'Ajay','ktm',91,'A'),
(2,'Jay','pkr',79,'A'),
(3,'Khanal','ktm',90,'A'),
(4,'RAm','pkr',79,'A'),
(5,'HAri','bkt',99,'A');

select address, count(roll_no) as total_student_in_that_city
# in this line we select address as group and count how many 
# roll_no unique 
# as name to number count in group

from student
# from table_name

group by address;
# group of address


# we also can make multiple group and assign their value 

# select address,marks , count(roll_no) as total number of student having same address and marks.
# from table name
# group by address,marks
# order by con1[asc|desc], col2[asc|desc];-- helps to make order ascending or dec...

create table student_h (
roll_no int primary key ,
name varchar(50),
address varchar(60) not null,
marks int,
grade varchar(60) not null 
);

insert into student_h values
(1,'Ajay','ktm',91,'A'),
(2,'Jay','pkr',79,'A'),
(3,'Khanal','ktm',90,'A'),
(4,'RAm','pkr',79,'A'),
(5,'HAri','bkt',99,'A');
select address, count(roll_no)
from student_h
group by address
having max(marks)>=90;

# here group by address and disply total student having marks >=90 in that city