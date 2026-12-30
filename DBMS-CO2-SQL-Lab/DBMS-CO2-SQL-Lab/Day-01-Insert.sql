#Co2
# 1. Scenario: College Training and Placement Management System
#Objective: creating tables

CREATE DATABASE placement_management;
USE placement_management;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);
CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100),
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT
);
CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(30),
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);
CREATE TABLE ScholarshipStudents (
    StudentID INT,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

show tables;

/*
2. Student Tasks – DML Commands
Activity 1: Inserting records into tables
Objective: Inserting records to the tables
*/

USE placement_management;

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(1, 'Arun Kumar', 'Male', 'MCA', 2, 8.50, 'Kozhikode'),
(2, 'Anjali P', 'Female', 'MCA', 2, 9.10, 'Kannur'),
(3, 'Rahul Raj', 'Male', 'MBA', 3, 7.80, 'Kochi'),
(4, 'Meera S', 'Female', 'MCA', 2, 9.50, 'Thrissur'),
(5, 'Akhil Das', 'Male', 'BCA', 6, 7.20, 'Kozhikode'),
(6, 'Sneha K', 'Female', 'BBA', 4, 8.80, 'Malappuram'),
(7, 'Vishnu R', 'Male', 'MCA', 2, 7.60, 'Wayanad'),
(8, 'Diya Thomas', 'Female', 'MBA', 3, 9.20, 'Kochi'),
(9, 'Adarsh M', 'Male', 'BCA', 6, 8.00, 'Kannur'),
(10, 'Neha Joseph', 'Female', 'BBA', 4, 8.70, 'Kottayam');


INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(101, 'Python Programming', 'John Mathew', 2000, 30),
(102, 'Web Development', 'Anu Thomas', 3000, 45),
(103, 'Data Science', 'Rahul Menon', 4000, 60),
(104, 'SQL Training', 'Priya Nair', 1500, 20);


INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID,
 RegistrationDate, Status, Score)
VALUES
(1, 1, 101, '2026-12-01', 'Completed', 85),
(2, 2, 103, '2026-12-02', 'Completed', 95),
(3, 3, 102, '2026-12-03', 'Registered', NULL),
(4, 4, 101, '2026-12-04', 'Completed', 92),
(5, 5, 104, '2026-12-05', 'Registered', NULL),
(6, 6, 102, '2026-12-06', 'Cancelled', NULL),
(7, 7, 103, '2026-12-07', 'Registered', NULL),
(8, 8, 103, '2026-12-08', 'Completed', 88),
(9, 9, 104, '2026-12-09', 'Cancelled', NULL),
(10, 10, 101, '2026-12-10', 'Completed', 90),
(11, 1, 102, '2026-12-11', 'Registered', NULL),
(12, 2, 104, '2026-12-12', 'Completed', 96);


-- Display all students
SELECT * FROM Students;

-- Display all training programmes
SELECT * FROM TrainingPrograms;

-- Display all student registrations
SELECT * FROM Registrations;


