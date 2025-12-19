CREATE DATABASE login_system;
CREATE USER 'ajay'@'localhost' IDENTIFIED BY 'ajay123';

GRANT ALL PRIVILEGES ON login_system.* TO 'ajay'@'localhost';
FLUSH PRIVILEGES;

USE login_system;
SHOW TABLES;

select * from users;
ALTER TABLE users ADD age INT;

ALTER TABLE users ADD address VARCHAR(255);

drop database login_system;
