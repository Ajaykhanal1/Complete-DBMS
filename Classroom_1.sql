create database triton;
use triton;
# drop database for delete database

create table student(
std_id int primary key,
std_name varchar(50) not null,
std_class varchar(50) not null,
std_contact numeric(50) unique,
stud_address varchar(50) not null,
std_dob date
);

# insert into student values()
insert into student (std_id, std_name, std_class, std_contact,
 stud_address, std_dob) values (1, "Ajay", "BCA", 989998988, "ktm", '2020-02-22');



#	select col1 ,col2 from table_name 
select * from student;
