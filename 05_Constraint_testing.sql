/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Testing Constraints
Purpose      : Applying Constraints 
Author       : Tom P Serbichan
Date         : 02-12-2026
--------------------------------------------------
*/
INSERT INTO department (department_name, building) 
VALUES ('Computer Applications', 'Block A'), 
('Commerce', 'Block B');

SELECT * FROM department;

INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

SELECT * FROM student;

INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 22, '2026-06-02', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'student2@gmail.com', 20, '2026-06-02', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'arun@gmail.com', 22, '2026-06-02', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anu', 'anu@gmail.com', 15, '2026-06-02', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Kiran', 'kiran@gmail.com', 20, '2026-06-02', 99);


INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Meera', 'meera@gmail.com', 20, '2026-06-03', 1);

SELECT * FROM student;
