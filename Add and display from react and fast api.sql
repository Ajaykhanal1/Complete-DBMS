create database fastapi_db;
create user 'fasrapi_user'@'localhost' identified by 'password123';
grant all privileges on fastapi_db.* to 'fastapi_user'@'localhost';
flush privileges;


CREATE DATABASE fastapi_db;
CREATE USER 'fastapi_user'@'localhost' IDENTIFIED BY 'password123';
GRANT ALL PRIVILEGES ON fastapi_db.* TO 'fastapi_user'@'localhost';
FLUSH PRIVILEGES;