-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 3: DATABASE, TABLES AND SAMPLE RECORDS

CREATE DATABASE IF NOT EXISTS Gym_Management;
USE Gym_Management;

CREATE TABLE MEMBER (
    Member_ID INT PRIMARY KEY,
    Name VARCHAR(80) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(100) UNIQUE,
    DOB DATE,
    Join_Date DATE NOT NULL,
    Address VARCHAR(200)
);

CREATE TABLE TRAINER (
    Trainer_ID INT PRIMARY KEY,
    Name VARCHAR(80) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(100) UNIQUE,
    Specialization VARCHAR(80) NOT NULL
);

CREATE TABLE MEMBERSHIP (
    Membership_ID INT PRIMARY KEY,
    Member_ID INT NOT NULL,
    Plan_Type VARCHAR(30) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    CHECK (Status IN ('Active','Expired','Suspended','Cancelled')),
    CHECK (End_Date >= Start_Date),
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID)
);

CREATE TABLE PAYMENT (
    Payment_ID INT PRIMARY KEY,
    Membership_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount >= 0),
    Payment_Date DATE NOT NULL,
    Payment_Method VARCHAR(25) NOT NULL
        CHECK (Payment_Method IN ('Cash','Card','UPI','Bank Transfer')),
    Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (Membership_ID) REFERENCES MEMBERSHIP(Membership_ID)
);

CREATE TABLE WORKOUT_PLAN (
    Plan_ID INT PRIMARY KEY,
    Member_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Goal VARCHAR(100),
    Plan_Details VARCHAR(500),
    Created_Date DATE NOT NULL,
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES TRAINER(Trainer_ID)
);

CREATE TABLE ATTENDANCE (
    Attendance_ID INT PRIMARY KEY,
    Member_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Check_In_Time TIME,
    Check_Out_Time TIME,
    CHECK (Check_Out_Time IS NULL OR Check_In_Time IS NULL
        OR Check_Out_Time >= Check_In_Time),
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID)
);

CREATE TABLE ASSESSMENT (
    Assessment_ID INT PRIMARY KEY,
    Member_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Assessment_Date DATE NOT NULL,
    Weight_Kg DECIMAL(5,2) CHECK (Weight_Kg > 0),
    Notes VARCHAR(500),
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES TRAINER(Trainer_ID)
);

-- Sample records
INSERT INTO MEMBER VALUES
(101,'Rahul','9876543210','rahul@gmail.com','2003-05-12','2025-01-10','Delhi'),
(102,'Aman','9876543211','aman@gmail.com','2002-08-15','2025-02-12','Punjab'),
(103,'Priya','9876543212','priya@gmail.com','2004-03-20','2025-03-01','Chandigarh');

INSERT INTO TRAINER VALUES
(201,'Amit','9988776655','amit@gmail.com','Weight Training'),
(202,'Neha','9988776656','neha@gmail.com','Yoga'),
(203,'Rohit','9988776657','rohit@gmail.com','Cardio');

INSERT INTO MEMBERSHIP VALUES
(301,101,'Monthly','2025-01-10','2025-02-10','Active'),
(302,102,'Quarterly','2025-02-12','2025-05-12','Active'),
(303,103,'Yearly','2025-03-01','2026-03-01','Active');

INSERT INTO PAYMENT VALUES
(401,301,1500.00,'2025-01-10','UPI','Paid'),
(402,302,4000.00,'2025-02-12','Card','Paid'),
(403,303,12000.00,'2025-03-01','Cash','Paid');

INSERT INTO WORKOUT_PLAN VALUES
(501,101,201,'Weight Loss','Cardio and strength training','2025-01-11'),
(502,102,202,'Flexibility','Yoga exercises','2025-02-13'),
(503,103,203,'General Fitness','Daily cardio','2025-03-02');

INSERT INTO ATTENDANCE VALUES
(601,101,'2025-01-12','08:00:00','09:00:00'),
(602,102,'2025-02-14','09:00:00','10:00:00'),
(603,103,'2025-03-03','07:00:00','08:00:00');

INSERT INTO ASSESSMENT VALUES
(701,101,201,'2025-01-15',75.50,'Good progress'),
(702,102,202,'2025-02-15',68.00,'Improving flexibility'),
(703,103,203,'2025-03-05',55.50,'Good fitness');
