/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course Table Creation
Purpose      : Creates a Course table to store Course details.
Author       : Tom P Serbichan
Date         : 02-12-2026
--------------------------------------------------
*/
use college_db;
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    course_duration INT CHECK (course_duration > 0),
    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),
    course_status VARCHAR(20) DEFAULT 'Active'
);
DESCRIBE course;