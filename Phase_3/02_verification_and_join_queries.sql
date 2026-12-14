-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 3: VERIFICATION, JOIN AND CONSTRAINT TEST QUERIES

USE Gym_Management;

-- Confirm table creation
SHOW TABLES;

-- Display table records
SELECT * FROM MEMBER;
SELECT * FROM TRAINER;
SELECT * FROM MEMBERSHIP;
SELECT * FROM PAYMENT;
SELECT * FROM WORKOUT_PLAN;
SELECT * FROM ATTENDANCE;
SELECT * FROM ASSESSMENT;

-- Inspect key and constraint definitions
SHOW CREATE TABLE MEMBERSHIP;
SHOW CREATE TABLE PAYMENT;
SHOW CREATE TABLE WORKOUT_PLAN;
SHOW CREATE TABLE ATTENDANCE;
SHOW CREATE TABLE ASSESSMENT;

-- JOIN 1: Member and Membership
SELECT m.Name, ms.Plan_Type, ms.Start_Date, ms.End_Date, ms.Status
FROM MEMBER m
JOIN MEMBERSHIP ms ON m.Member_ID = ms.Member_ID;

-- JOIN 2: Member, Membership and Payment
SELECT m.Name, ms.Plan_Type, p.Amount, p.Payment_Date,
       p.Payment_Method, p.Status AS Payment_Status
FROM MEMBER m
JOIN MEMBERSHIP ms ON m.Member_ID = ms.Member_ID
JOIN PAYMENT p ON ms.Membership_ID = p.Membership_ID;

-- JOIN 3: Member, Trainer and Workout Plan
SELECT m.Name AS Member_Name, t.Name AS Trainer_Name,
       wp.Goal, wp.Plan_Details
FROM WORKOUT_PLAN wp
JOIN MEMBER m ON wp.Member_ID = m.Member_ID
JOIN TRAINER t ON wp.Trainer_ID = t.Trainer_ID;

-- JOIN 4: Member, Trainer and Assessment
SELECT m.Name AS Member_Name, t.Name AS Trainer_Name,
       a.Assessment_Date, a.Weight_Kg, a.Notes
FROM ASSESSMENT a
JOIN MEMBER m ON a.Member_ID = m.Member_ID
JOIN TRAINER t ON a.Trainer_ID = t.Trainer_ID;

-- Expected to FAIL: Member_ID 999 does not exist.
-- Run separately; do not run with the successful statements.
INSERT INTO MEMBERSHIP
VALUES (999,999,'Monthly','2025-01-01','2025-02-01','Active');

-- Expected to FAIL: Member_ID 101 already exists.
-- Run separately; do not run with the successful statements.
INSERT INTO MEMBER
VALUES (101,'Duplicate','9000000000','duplicate@gmail.com',
        '2000-01-01','2025-01-01','Delhi');
