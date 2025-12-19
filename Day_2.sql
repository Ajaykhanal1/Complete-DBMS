CREATE DATABASE Day_2;
USE Day_2;

CREATE TABLE department(
    id INT PRIMARY KEY,
    dep_name VARCHAR(50) NOT NULL
);

CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dep_id INT,
    FOREIGN KEY (dep_id) REFERENCES department(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

insert into department values(1,"IT"),(2,"HR");
insert into employee values(101,"Ajay",1),(102,"Khanal",2);

SELECT 
    *
FROM
    department;
SHOW CREATE TABLE employee;

delete from department where id=2;
update department set id = 10  where id =1;

create table age_check(
age int check (age>=18),
city varchar(50) check (city="ktm")
);
insert into age_check values(18,"ktm"),(18,"ktm");
