/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Populating the Database
Purpose      : Inserting more data into the tables
Author       : Tom P Serbichan
Date         : 04-12-2026
--------------------------------------------------
*/

# Part A

Use college_db;

INSERT INTO department (department_name, building) 
VALUES ('Science', 'Block C'),('Arts', 'Block D');

INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 5);

Select * from student;

INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

Select * from Course;

Describe Student;


Select * from Department;


# Part B

use college_db;
UPDATE student SET department_id = 2 WHERE student_name = 'Arun Kumar';
update course SET course_fee = course_fee + (course_fee * 0.10);
delete from student where student_name="Amit Singh";
delete from department where department_id="11";
select * from department;
select * from student;
select * from course;

#Part C

use college_db;

ALTER TABLE student ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE student MODIFY COLUMN student_name VARCHAR(100);
DESCRIBE student;
ALTER TABLE department DROP COLUMN building;
select * from department;

#Part D

use college_db;
select * from student where age > 20 and department_id="1";
select * from student where email like '%@gmail.com';
select * from student order by admission_date desc;
select count(*) as student_count from student;
select avg(age) as avg_age from student;
SELECT department_id, COUNT(*) AS total_students FROM student GROUP BY department_id;
select student_name, email, department_name from student s join department d on s.department_id = d.department_id;
