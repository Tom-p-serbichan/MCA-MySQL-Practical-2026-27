
-- CO2: MODULE 2 - DML COMMANDS AND BASIC SELECT
-- Activity 4: Inserting Records Using a Subquery
-- Database: College Student Training and Placement


USE placement_management;

-- -----------------------------------------------------
-- Description:
-- The college wants to maintain a separate list of
-- students eligible for scholarship consideration.
-- Students having a CGPA greater than or equal to 8.0
-- are eligible for scholarships.
--
-- This activity demonstrates INSERT INTO SELECT
-- using a subquery and conditional selection.
-- -----------------------------------------------------


-- Task 1: Insert all eligible students into
-- ScholarshipStudents using a subquery.
-- Eligibility criterion: CGPA >= 8.0.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- Task 2: Display all scholarship students.

SELECT * FROM ScholarshipStudents;


-- Task 3: Update the CGPA of a student in the
-- original Students table to make the student eligible.
-- Change StudentID 5 CGPA from 7.20 to 8.20.

UPDATE Students
SET CGPA = 8.20
WHERE StudentID = 5;

-- Verify the updated student details.

SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE StudentID = 5;


-- Task 4: Insert newly eligible students into
-- ScholarshipStudents using another subquery.
-- NOT EXISTS prevents inserting students already
-- present in the scholarship table.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM Students s
WHERE s.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents ss
    WHERE ss.StudentID = s.StudentID
);

-- Task 5: Verify the final scholarship records.

SELECT * FROM ScholarshipStudents;

-- Count the total number of scholarship students.

SELECT COUNT(*) AS TotalScholarshipStudents
FROM ScholarshipStudents;



