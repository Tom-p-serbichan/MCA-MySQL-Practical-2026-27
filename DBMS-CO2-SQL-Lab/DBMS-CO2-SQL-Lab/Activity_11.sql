
-- Activity 11: Using BETWEEN
-- Description:
-- To shortlist students based on CGPA and semester ranges,
-- and retrieve training programmes and registrations
-- based on fee and score ranges.

USE placement_db;

-- 1. Display students whose CGPA is between 7.0 and 8.5
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

-- 2. Display students whose CGPA is between 6.0 and 7.5
SELECT *
FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

-- 3. Display training programmes whose fees are between 3000 and 8000
SELECT *
FROM TrainingPrograms
WHERE Fees BETWEEN 3000 AND 8000;

-- 4. Display registrations with scores between 60 and 80
SELECT *
FROM Registrations
WHERE Score BETWEEN 60 AND 80;

-- 5. Display students whose semester is between 2 and 4
SELECT *
FROM Students
WHERE Semester BETWEEN 2 AND 4;

-- Verification:
-- BETWEEN includes both boundary values.
-- Check students with CGPA exactly 7.0 and 8.5
SELECT *
FROM Students
WHERE CGPA IN (7.0, 8.5);
