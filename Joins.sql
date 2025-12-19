create database joins;
use joins;

create table student(
id int primary key,
s_name varchar(90)
);

create table course(
id int primary key,
c_name varchar(90)
);

insert into student
(id, s_name)
values
(101,"Ajay"),
(102,"Khanal"),
(103,"Ram");

insert into course
(id, c_name)
values
(101,"BCA"),
(105,"Phyton"),
(103,"Science");

#		Inner Joins--A intersection B
select * from student
inner join course
on student.id = course.id;

#		Left Joins --  A
select * from student as s
left join course as c
on  s.id = c.id;

#		Right Joins -- B
select * from student as s
right join course as c
on s.id = c.id;

#		Full Joins -- A union B
select * from student as s
left join course as c
on s.id = c.id
union		#		Union always send unique value no duplicate
select * from student as s 
right join course as c 
on s.id = c.id;


#	Left Exclusive Join -- Only A
select * from student as s
left join course as c 
on s.id = c.id
where c.id is null;

#	Right Exclusive Join -- Only B
select * from Student as s 
right join course as c 
on s.id = c.id
where s.id is null;


# A intersection B
select * from student as s
inner join course as c
on s.id = c.id;




#					Seft Joins -- hirarical joins 
create table employee(
emp_id int primary key,
emp_name varchar(90),
manager_id int
); 
insert into employee
(emp_id, emp_name, manager_id) values
(101,"Ajay",102),
(102,"Khanal",103),
(103,"Ram",204);

# 					Self join
select a.emp_name as Manager_name , b.emp_name 
from employee as a
join employee as b
on a.emp_id = b.manager_id;