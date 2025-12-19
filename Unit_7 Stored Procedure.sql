create database tutorial;
use tutorial;

create table users(
id int primary key auto_increment,
name varchar(90) not null,
email varchar(88) not null
);

insert into users values(1,"Ajay","khanalajay9848@gmail.com");


DELIMITER $$

CREATE PROCEDURE hello()
BEGIN
    SELECT 'Hello Ajay, this is stored procedure!' AS message;
END $$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE hel()
BEGIN
    SELECT 'Hello Ajay, this is stored procedure!' AS message;
    select * from users;
END $$

DELIMITER ;

CALL hel();


-- Input from invoke
DELIMITER $$
CREATE PROCEDURE SAY(IN YOURNAME varchar(90))
begin
SELECT concat('Hello, ',YOURNAME) as message;
end $$
DELIMITER ;

call SAY("Ajay");









-- Stored procedure from college study sir la padako 

use tutorial;


/* 1. Create Student table*/
create table Student(
S_id int primary key,
S_name varchar(90),
S_contact bigint,
S_dob date,
S_address varchar(90),
Gender char(1)
);


/* 2. Create Enroll table */
create table Enroll(
E_id int primary key auto_increment,
S_id int,
EnrollDate date,
foreign key (S_id) references Student(S_id)
);


/* 3. Insert sample data into Student table */
INSERT INTO Student (S_id, S_name, S_contact, S_dob, S_address, Gender)
VALUES
(101, 'RAM', 9876543210, '2058-01-12', 'Kathmandu', 'M'),
(102, 'SITA', 9825416374, '2060-05-16', 'Jorpati', 'F'),
(103, 'GITA', 9845123678, '2059-05-10', 'Lalitpur', 'F');



/* 4. Insert sample data into Enroll table */
INSERT INTO Enroll (S_id, EnrollDate)
VALUES
(101, '2080-01-01'),
(102, '2080-02-15'),
(103, '2080-03-20');


/* 						Creating Stored procedure						*/

-- It is a SQL function once created run anywhere any time 



/*
CREATE PROCEDURE ListStudents
AS
BEGIN
    SELECT * FROM Student;
END;
*/-- in this way we can create stored procedure and call by --EXEC ListStudents;
DELIMITER $$
create procedure SP_enrollstudent()

begin
	select
	Enroll.S_id,
    Student.S_name,
    Enroll.EnrollDate,
    Student.S_contact
	from Student
	inner join Enroll
on Student.S_id = Enroll.S_id;
end$$
DELIMITER ;

CALL SP_enrollstudent();
-- Now if we call this fuction anytime we can execute these code 
-- from here i got Mysql and Mssql are two different things having different code


-- 	Creating a new procedure to addNewStudent

delimiter $$
create procedure SP_student()
begin
	INSERT INTO Student (S_id, S_name, S_contact, S_dob, S_address, Gender)
    VALUES (123, 'jay', 9851637488, '2068-05-16', 'KTM', 'M');
end$$
delimiter ;
call SP_student(); -- helps to add newStudent
INSERT INTO Enroll (S_id, EnrollDate)
VALUES (123, NOW());-- helps to add in enroll and show in SP


-- If you want to add anther column you have to drop SP first that re-create it
DELIMITER $$
DROP PROCEDURE IF EXISTS SP_enrollstudent$$
CREATE PROCEDURE SP_enrollstudent()
BEGIN 
    SELECT
        Enroll.S_id,
        Student.S_name,
        Enroll.EnrollDate,
        Student.S_contact,
        Student.S_address
    FROM Student
    INNER JOIN Enroll
    ON Student.S_id = Enroll.S_id;
END$$
DELIMITER ;

-- TO execute ths SP
call SP_enrollstudent();

-- Drop SP
drop procedure if exists SP_enrollstudent;








-- 		making sp with Parameter to search 

DELIMITER $$

CREATE PROCEDURE SP_student_by_address(IN in_address VARCHAR(100))
BEGIN
    SELECT *
    FROM Student
    WHERE S_address = in_address;
END$$

DELIMITER ;
CALL SP_student_by_address('KTM');  -- returns only students with S_address = 'KTM'
