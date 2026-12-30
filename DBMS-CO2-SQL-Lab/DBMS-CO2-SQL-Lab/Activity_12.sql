
-- Activity 12: Using IN
-- Description:
-- To retrieve students based on departments, cities and semesters,
-- registrations based on status, and programmes based on trainers.

USE placement_db;

-- 1. Display students belonging to MCA, MBA or BCA departments
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- 2. Display students from Kottayam, Idukki or Ernakulam
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 3. Display registrations with Registered or Completed status
SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');

-- 4. Display training programmes conducted by either of two trainers
SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('Trainer A', 'Trainer B');

-- 5. Display students belonging to Semester 2, 3 or 4
SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);

-- Verification:
-- Display distinct departments and cities available
SELECT DISTINCT Department FROM Students;
SELECT DISTINCT City FROM Students;

-- Display available trainers
SELECT DISTINCT Trainer FROM TrainingPrograms;
