
-- Activity 19: Combining Logical Operators
-- Description:
-- To shortlist students and registrations for advanced placement
-- training by combining AND, OR, NOT and comparison operators.

USE placement_db;

-- 1. Display MCA students whose CGPA is greater than 8.0
-- and who are in Semester 2 or Semester 4
SELECT *
FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);

-- 2. Display students belonging to MCA or MBA
-- and having CGPA greater than 7.5
SELECT *
FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;

-- 3. Display registrations that are Completed with score > 70
-- OR Registered with score > 80
SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);

-- 4. Display students who are NOT from Kottayam
-- and have CGPA greater than 7.0
SELECT *
FROM Students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;

-- 5. Display students whose CGPA is between 7.0 and 9.0
-- and who belong to either MCA or MBA
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');

-- Verification:
-- Display student details for checking conditions
SELECT StudentID, StudentName, Department, Semester, CGPA, City
FROM Students;

-- Display registration details for checking conditions
SELECT RegistrationID, Status, Score
FROM Registrations;
