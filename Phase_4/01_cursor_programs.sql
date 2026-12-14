-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 4: TWO CURSOR PROGRAMS
USE Gym_Management;

-- Cursor Program 1: Membership Expiry Updater
DELIMITER $$
CREATE PROCEDURE UpdateExpiredMemberships()
BEGIN
    DECLARE v_membership_id INT;
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_updated INT DEFAULT 0;

    DECLARE membership_cursor CURSOR FOR
        SELECT Membership_ID
        FROM MEMBERSHIP
        WHERE Status = 'Active'
          AND End_Date < CURDATE();

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        RESIGNAL;
    END;

    OPEN membership_cursor;

    membership_loop: LOOP
        FETCH membership_cursor INTO v_membership_id;
        IF v_done = 1 THEN
            LEAVE membership_loop;
        END IF;

        UPDATE MEMBERSHIP
        SET Status = 'Expired'
        WHERE Membership_ID = v_membership_id;

        SET v_updated = v_updated + ROW_COUNT();
    END LOOP;

    CLOSE membership_cursor;
    SELECT v_updated AS Memberships_Updated;
END$$
DELIMITER ;

-- Execute and verify Cursor Program 1
CALL UpdateExpiredMemberships();

SELECT Membership_ID, Member_ID, End_Date, Status
FROM MEMBERSHIP
ORDER BY Membership_ID;


-- Cursor Program 2: Member Attendance Summary
DELIMITER $$
CREATE PROCEDURE GenerateAttendanceSummary()
BEGIN
    DECLARE v_member_id INT;
    DECLARE v_member_name VARCHAR(80);
    DECLARE v_total_visits INT;
    DECLARE v_done INT DEFAULT 0;

    DECLARE attendance_cursor CURSOR FOR
        SELECT m.Member_ID, m.Name, COUNT(a.Attendance_ID)
        FROM MEMBER m
        INNER JOIN ATTENDANCE a
            ON m.Member_ID = a.Member_ID
        GROUP BY m.Member_ID, m.Name
        ORDER BY m.Member_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS Attendance_Summary_Temp;
    CREATE TEMPORARY TABLE Attendance_Summary_Temp (
        Member_ID INT,
        Member_Name VARCHAR(80),
        Total_Visits INT
    );

    OPEN attendance_cursor;

    attendance_loop: LOOP
        FETCH attendance_cursor
        INTO v_member_id, v_member_name, v_total_visits;

        IF v_done = 1 THEN
            LEAVE attendance_loop;
        END IF;

        INSERT INTO Attendance_Summary_Temp
        VALUES (v_member_id, v_member_name, v_total_visits);
    END LOOP;

    CLOSE attendance_cursor;

    SELECT Member_ID, Member_Name, Total_Visits
    FROM Attendance_Summary_Temp
    ORDER BY Member_ID;
END$$
DELIMITER ;

-- Execute Cursor Program 2
CALL GenerateAttendanceSummary();
