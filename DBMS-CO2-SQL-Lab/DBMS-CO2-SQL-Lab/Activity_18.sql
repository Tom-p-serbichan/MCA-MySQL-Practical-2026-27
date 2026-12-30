
-- Activity 18: Using NOT
-- Description:
-- To exclude specific categories of students, registrations
-- and training programmes using the NOT logical operator.

USE placement_db;

-- 1. Display all students who do NOT belong to MCA department
SELECT *
FROM Students
WHERE NOT Department = 'MCA';

-- 2. Display registrations whose status is NOT Cancelled
SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';

-- 3. Display students whose CGPA is NOT between 6.0 and 8.0
SELECT *
FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

-- 4. Display students who are NOT from Kottayam or Idukki
SELECT *
FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

-- 5. Display training programmes whose fees are NOT
-- between 3000 and 8000
SELECT *
FROM TrainingPrograms
WHERE Fees NOT BETWEEN 3000 AND 8000;

-- Verification:
-- Display all departments and cities
SELECT DISTINCT Department, City
FROM Students;

-- Display all registration statuses
SELECT DISTINCT Status
FROM Registrations;

-- Display all programme fees
SELECT ProgramName, Fees
FROM TrainingPrograms;
