
-- Activity 15: Using IS NULL and IS NOT NULL
-- Description:
-- To identify student and registration records
-- containing missing or available information using NULL conditions.

USE placement_db;

-- Ensure some records contain NULL values in optional attributes
-- Set City as NULL for one student
UPDATE Students
SET City = NULL
WHERE StudentID = 1;

-- Set Score as NULL for one registration
UPDATE Registrations
SET Score = NULL
WHERE RegistrationID = 1;

-- 1. Display students whose City is NULL
SELECT *
FROM Students
WHERE City IS NULL;

-- 2. Display students whose City is NOT NULL
SELECT *
FROM Students
WHERE City IS NOT NULL;

-- 3. Display registrations whose Score is NULL
SELECT *
FROM Registrations
WHERE Score IS NULL;

-- 4. Display registrations whose Score is NOT NULL
SELECT *
FROM Registrations
WHERE Score IS NOT NULL;

-- 5. Display students whose CGPA is NULL
SELECT *
FROM Students
WHERE CGPA IS NULL;

-- Verification:
-- Check NULL and NOT NULL values in student records
SELECT StudentID, StudentName, City, CGPA
FROM Students;

-- Check NULL and NOT NULL values in registration records
SELECT RegistrationID, StudentID, Score
FROM Registrations;
