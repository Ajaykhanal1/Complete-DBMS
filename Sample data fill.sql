create database Colleges;
use Colleges;

create table student(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(40)
);

insert into student
(rollno, name, marks, grade, city) 
values
(101,"anil",78,"c","kailali"),
(102,"ram",80,"a","lamki"),
(103,"hari",84,"a","kathmandu"),
(104,"Krish",90,"a","dubai");

# Select Co1 ,co2 from tablename
select * from student;

# where use to print specific condition #city ="kathmandu"
select * from student where marks>=80;

# we can use  different operator to get result print
#  Eg.  marks>=80 and city="lamki"  

# between 80 and 90  for range 
# city in ("kailali","lamki")
#city not in ("kailali","lamki")

# to print only 3 first student use limit 3 after student

# print by order 
# selete * from student order by city ASC;
# for ascending 



# Aggregate Functions
# select count(rollno) from student # Count()
# select max(marks) from student
# min()
# sum()
# avg()
