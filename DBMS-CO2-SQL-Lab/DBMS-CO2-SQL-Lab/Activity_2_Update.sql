-- CO2: MODULE 2 - DML COMMANDS AND BASIC SELECT
-- Activity 2: Updating Existing Records
-- Database: College Student Training and Placement
-- =====================================================

use placement_management;

-- -----------------------------------------------------
-- Description:
-- This activity demonstrates how to update existing
-- student details, training programme information and
-- student registration records using UPDATE statements.
-- -----------------------------------------------------

-- Task 1: Change the city of a student
-- Change the city of StudentID 1 to Thiruvananthapuram.

UPDATE Students
SET City = 'Thiruvananthapuram'
WHERE StudentID = 1;

-- Verification
SELECT * FROM Students
WHERE StudentID = 1;

-- Task 2: Update the CGPA of a particular student
-- Change the CGPA of StudentID 3 to 8.40.

UPDATE Students
SET CGPA = 8.40
WHERE StudentID = 3;

-- Verification
SELECT StudentID, StudentName, CGPA
FROM Students
WHERE StudentID = 3;

-- Task 3: Increase the fee of a training programme by 10%
-- Increase the fee of ProgramID 101 by 10%.

UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 101;

-- Verification
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;

-- Task 4: Change a student's registration status
-- Change RegistrationID 11 from Registered to Completed.

UPDATE Registrations
SET Status = 'Completed',
    Score = 90
WHERE RegistrationID = 11;

-- Verification
SELECT * FROM Registrations
WHERE RegistrationID = 11;

-- Task 5: Update scores of students registered
-- for a particular training programme.
-- Set scores of all registrations for ProgramID 104 to 80.

UPDATE Registrations
SET Score = 80
WHERE ProgramID = 104;

-- Verification
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE ProgramID = 104;

-- Task 6: Update the status of all registrations
-- belonging to a particular programme.
-- Mark all registrations for ProgramID 102 as Completed.

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 102;

-- Verification
SELECT RegistrationID, StudentID, ProgramID, Status
FROM Registrations
WHERE ProgramID = 102;