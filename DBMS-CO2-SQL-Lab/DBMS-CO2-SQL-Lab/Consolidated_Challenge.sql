
-- Consolidated Challenge: Placement Officer's Report
-- Description:
-- To generate an advanced placement eligibility report
-- using SELECT statements, subqueries, DML commands
-- and transaction control statements.

USE placement_db;

-- 1. Display all students belonging to MCA and MBA
SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA');

-- 2. Identify students with CGPA above 8.0
SELECT *
FROM Students
WHERE CGPA > 8.0;

-- 3. Identify students whose CGPA is higher than
-- every student in the BCA department
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 4. Display students from Kottayam, Idukki and Ernakulam
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 5. Display students whose names start with A
-- and whose CGPA is above 7.0
SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;

-- 6. Display students whose CGPA is between 7.0 and 9.0
-- excluding students from Kottayam
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';

-- 7. Identify students who completed training
-- and obtained scores above 75
SELECT s.StudentID, s.StudentName, r.Status, r.Score
FROM Students s
JOIN Registrations r
ON s.StudentID = r.StudentID
WHERE r.Status = 'Completed'
AND r.Score > 75;

-- 8. Identify students who have not received training scores
SELECT s.StudentID, s.StudentName, r.RegistrationID, r.Score
FROM Students s
JOIN Registrations r
ON s.StudentID = r.StudentID
WHERE r.Score IS NULL;

-- 9. Calculate training fees after applying a 10% discount
SELECT ProgramID, ProgramName, Fees,
       Fees * 0.10 AS Discount_Amount,
       Fees * 0.90 AS Discounted_Fee
FROM TrainingPrograms;

-- 10. Insert eligible students into ScholarshipStudents
-- using a subquery
INSERT INTO ScholarshipStudents
SELECT *
FROM Students
WHERE CGPA >= 8.0;

-- Verify inserted scholarship students
SELECT *
FROM ScholarshipStudents;

-- 11. Update the status of selected registrations
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 2;

-- Verify updated registration
SELECT *
FROM Registrations
WHERE RegistrationID = 2;

-- 12. Delete cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify deletion
SELECT *
FROM Registrations
WHERE Status = 'Cancelled';

-- 13. Demonstrate a transaction using COMMIT
START TRANSACTION;

UPDATE Students
SET CGPA = 8.5
WHERE StudentID = 2;

-- Permanently save the transaction
COMMIT;

-- Verify committed changes
SELECT *
FROM Students
WHERE StudentID = 2;

-- 14. Demonstrate a transaction using ROLLBACK
START TRANSACTION;

UPDATE Students
SET CGPA = 5.0
WHERE StudentID = 3;

-- Cancel the uncommitted changes
ROLLBACK;

-- Verify that the original value remains unchanged
SELECT *
FROM Students
WHERE StudentID = 3;
