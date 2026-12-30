
-- Activity 6: Transaction Management - ROLLBACK

-- Problem Description:
-- The placement officer accidentally modifies the fee of a
-- training programme. ROLLBACK is used to undo the incorrect
-- update and restore the original fee.

-- 1. Display the current fee of the training programme
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 2. Start a transaction
START TRANSACTION;

-- 3. Update the fee to an incorrect amount
UPDATE TrainingPrograms
SET Fee = 100
WHERE ProgramID = 1;

-- 4. Display the modified fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 5. Undo the incorrect update
ROLLBACK;

-- 6. Verify that the original fee is restored
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 7. Start another transaction
START TRANSACTION;

-- 8. Perform a correct fee update
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- 9. Verify the updated fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- 10. Permanently save the correct update
COMMIT;

-- 11. Verify that the committed fee remains saved
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;
