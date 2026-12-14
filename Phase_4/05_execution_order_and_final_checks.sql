-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 4: EXECUTION ORDER AND FINAL CHECKS
USE Gym_Management;

-- Run the CREATE PROCEDURE blocks from 01_cursor_programs.sql first.
CALL UpdateExpiredMemberships();
CALL GenerateAttendanceSummary();

-- Run the CREATE PROCEDURE blocks from 02_stored_procedures.sql.
-- Execute their demonstration CALL statements from that file after confirming
-- the demonstration IDs (304 and 404) are unused.

-- Run the CREATE FUNCTION blocks from 03_user_defined_functions.sql.
SELECT Membership_ID,
       CalculateRemainingDays(Membership_ID) AS Remaining_Days
FROM MEMBERSHIP;

SELECT Membership_ID,
       CalculateTotalPayment(Membership_ID) AS Total_Payment
FROM MEMBERSHIP;

-- Run the CREATE TRIGGER blocks from 04_triggers.sql.
-- Optional invalid test statements in that file are expected to fail and
-- should be executed separately.
