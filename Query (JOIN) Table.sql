create database JoinTable;
use JoinTable;

create table student(
id int primary key,
s_name varchar(50) not null
);

create table course(
id int primary key,
c_name varchar(50) not null
);

create table enroll(
id int primary key,
student_id int,
course_id int,
enrolldate date,
foreign key (student_id) references student(id),
foreign key (course_id) references course(id)
);

insert into student values
(1,'Ajay'),
(2,'Khanal'),
(3,'Rahul');

INSERT INTO course VALUES
(101, 'Python'),
(102, 'Database'),
(103, 'Web Development');

insert into enroll values
(1,1,101,'2020-09-02'),
(2, 2, 102, '2025-01-12'),
(3, 3, 103, '2025-01-15');

select student.s_name,
		course.c_name,
        enroll.enrolldate	
from student
join enroll on student.id = enroll.student_id
# this join helps to connect primary kry with foreign key
# where id -- student_id

join course on course.id = enroll.course_id;
# where id -- course_id 

# this is useful for get data from those student course and enroll table 
