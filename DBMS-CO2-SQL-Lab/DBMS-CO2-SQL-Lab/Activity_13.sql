
-- Activity 13: Using ALL with a Subquery
-- Description:
-- To compare CGPA, registration scores and training programme fees
-- against all values returned by subqueries using the ALL operator.

USE placement_db;

-- 1. Display students whose CGPA is greater than ALL
-- the CGPAs of students belonging to the BCA department
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 2. Display registrations whose score is greater than ALL
-- the scores obtained by students in a specified training programme
SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT r.Score
    FROM Registrations r
    JOIN TrainingPrograms t
    ON r.ProgramID = t.ProgramID
    WHERE t.ProgramName = 'Java Programming'
    AND r.Score IS NOT NULL
);

-- 3. Display training programmes whose fees are greater than ALL
-- the fees of programmes conducted by a particular trainer
SELECT *
FROM TrainingPrograms
WHERE Fees > ALL (
    SELECT Fees
    FROM TrainingPrograms
    WHERE Trainer = 'Trainer A'
);

-- Verification:
-- Display CGPAs of BCA students
SELECT StudentName, CGPA
FROM Students
WHERE Department = 'BCA';

-- Display scores for the specified training programme
SELECT t.ProgramName, r.Score
FROM Registrations r
JOIN TrainingPrograms t
ON r.ProgramID = t.ProgramID
WHERE t.ProgramName = 'Java Programming';

-- Display programmes conducted by the specified trainer
SELECT ProgramName, Fees, Trainer
FROM TrainingPrograms
WHERE Trainer = 'Trainer A';
