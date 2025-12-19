create database subquries;
use subquries;
create table student(
roll_no int primary key,
name varchar(90),
marks int
);

insert into student 
(roll_no, name, marks) values
(101,"Ajay", 90),
(102,"Khanal",90),
(103,"Ram",99),
(104,"Shyam",80);

# Find the name of student whose marks are greater than average

select avg(marks)
from student;

select name , marks
from student
where marks > (select avg(marks)from student);


#		Print even number student lists	

select roll_no , name
from student 
where roll_no % 2= 0;


# find the max  marks from specific area students

create table st(
  id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    marks INT
);
INSERT INTO st (id, name, city, marks) VALUES
(1, 'Ajay', 'ktm', 85),
(2, 'Ram', 'pkd', 88),
(3, 'Hari', 'ktm', 92),
(4, 'Sita', 'ktm', 78);

select max(marks)
from st
where city ="ktm";



#				 View where only one can have access for specific part of data

create view teacher as
select id ,name
from st;

select * from teacher;  # teacher have only access of id and name of student 
