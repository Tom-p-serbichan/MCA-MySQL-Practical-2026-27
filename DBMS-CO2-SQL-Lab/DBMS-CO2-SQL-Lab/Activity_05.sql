
-- Activity 5: Transaction Management - COMMIT

-- Problem Description:
-- The placement officer needs to increase the fee of a
-- selected training programme by Rs. 500 after management approval.
-- The updated fee must be permanently saved using COMMIT.

-- 1. Display the existing training programme fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 2. Start a transaction
START TRANSACTION;

-- 3. Increase the programme fee by Rs. 500
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- 4. Verify the updated fee before committing
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 5. Permanently save the changes
COMMIT;

-- 6. Verify that the committed change is retained
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;
