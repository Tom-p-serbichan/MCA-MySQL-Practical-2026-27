-- CO2: MODULE 2 - DML COMMANDS AND BASIC SELECT
-- Activity 3: Deleting Records
-- Database: College Student Training and Placement


USE placement_management;

-- -----------------------------------------------------
-- Description:
-- This activity demonstrates deleting registration
-- records using DELETE FROM and WHERE statements.
-- It also examines referential integrity constraints
-- when deleting a student who has associated registrations.
-- -----------------------------------------------------


-- Task 1: Delete a registration using RegistrationID
-- Delete the registration with RegistrationID 11.

DELETE FROM Registrations
WHERE RegistrationID = 11;

-- Verification
SELECT * FROM Registrations
WHERE RegistrationID = 11;



-- Task 2: Delete all cancelled registrations
-- Remove all registrations having status Cancelled.

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verification
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- Task 3: Delete registrations belonging to a
-- particular training programme.
-- Delete all registrations for ProgramID 104.

DELETE FROM Registrations
WHERE ProgramID = 104;

-- Verification
SELECT * FROM Registrations
WHERE ProgramID = 104;


-- Task 4: Verify the deleted records
-- Display all remaining registrations.

SELECT * FROM Registrations;


-- Task 5: Attempt to delete a student who has
-- associated registrations.
-- Attempt to delete StudentID 1.

DELETE FROM Students
WHERE StudentID = 1;

-- Verification
SELECT * FROM Students
WHERE StudentID = 1;

SELECT * FROM Registrations
WHERE StudentID = 1;



