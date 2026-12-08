/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Department Table Creation
Purpose      : Creates a Department table to maintain
college department information.
Author       : Tom P Serbichan
Date         : 02-12-2026
--------------------------------------------------
*/
SELECT DATABASE();
USE college_db;
CREATE TABLE Department
(
   department_id INT PRIMARY KEY AUTO_INCREMENT,
   department_name VARCHAR(50) NOT NULL UNIQUE,
   building VARCHAR(50) DEFAULT 'Main Block'
);
show tables;
DESCRIBE department;
