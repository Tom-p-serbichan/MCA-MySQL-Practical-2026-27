
-- Activity 14: Using LIKE
-- Description:
-- To search for students and training programmes
-- using pattern matching with the LIKE operator.

USE placement_db;

-- 1. Display students whose names begin with the letter 'A'
SELECT *
FROM Students
WHERE StudentName LIKE 'A%';

-- 2. Display students whose names end with the letter 'a'
SELECT *
FROM Students
WHERE StudentName LIKE '%a';

-- 3. Display students whose names contain the sequence 'an'
SELECT *
FROM Students
WHERE StudentName LIKE '%an%';

-- 4. Display students whose names have 'a' as the second character
SELECT *
FROM Students
WHERE StudentName LIKE '_a%';

-- 5. Display training programmes whose names contain the word 'Java'
SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

-- 6. Display students whose names contain exactly five characters
SELECT *
FROM Students
WHERE StudentName LIKE '_____';

-- Verification:
-- Display all student names
SELECT StudentID, StudentName
FROM Students;

-- Display all training programme names
SELECT ProgramID, ProgramName
FROM TrainingPrograms;
