
-- Activity 7: Simple SELECT Statements

-- Problem Description:
-- The placement officer wants to view all records and
-- retrieve specific columns from the Students,
-- TrainingPrograms and Registrations tables.

-- 1. Display all records from the Students table
SELECT *
FROM Students;

-- 2. Display all records from the TrainingPrograms table
SELECT *
FROM TrainingPrograms;

-- 3. Display all records from the Registrations table
SELECT *
FROM Registrations;

-- 4. Display StudentName, Department and CGPA
SELECT StudentName, Department, CGPA
FROM Students;

-- 5. Display ProgramName and Fee
SELECT ProgramName, Fee
FROM TrainingPrograms;

-- 6. Display StudentID, ProgramID and Status
SELECT StudentID, ProgramID, Status
FROM Registrations;

-- 7. Display student names and CGPAs using column aliases
SELECT
    StudentName AS `Student Name`,
    CGPA AS `Student CGPA`
FROM Students;
