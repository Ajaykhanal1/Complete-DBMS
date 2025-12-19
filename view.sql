create database StudentCourseDB;
use StudentCourseDB;

CREATE TABLE student (
    id INT PRIMARY KEY,
    s_name VARCHAR(50) NOT NULL,
    city VARCHAR(30),
    marks INT
);


CREATE TABLE course (
    id INT PRIMARY KEY,
    c_name VARCHAR(50) NOT NULL
);

CREATE TABLE enroll (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES student(id),
    FOREIGN KEY (course_id) REFERENCES course(id)
);

-- Insert Sample Data
INSERT INTO student VALUES
(1, 'Ajay', 'ktm', 85),
(2, 'Ram', 'pkd', 88),
(3, 'Hari', 'ktm', 92),
(4, 'Sita', 'ktm', 78);

INSERT INTO course VALUES
(101, 'Python'),
(102, 'Web Development'),
(103, 'Database');

INSERT INTO enroll VALUES
(1, 1, 101),
(2, 2, 102),
(3, 3, 101),
(4, 4, 103),
(5, 1, 103);

create view student_course_detail as
select
s.id as student_id,
s.s_name as student_name,
c.id as course_id,
c.c_name as course_name
from student s
join enroll e on s.id = e.student_id
join course c on c.id = e.course_id;

select * from student_course_detail;