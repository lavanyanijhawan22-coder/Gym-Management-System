-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 4: TWO USER-DEFINED FUNCTIONS
USE Gym_Management;

-- Function 1: Calculate Membership Remaining Days
DELIMITER $$
CREATE FUNCTION CalculateRemainingDays(
    p_membership_id INT
)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_end_date DATE;
    DECLARE v_days INT;

    IF p_membership_id IS NULL OR p_membership_id <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid membership ID';
    END IF;

    BEGIN
        DECLARE CONTINUE HANDLER FOR NOT FOUND
            SET v_end_date = NULL;

        SELECT End_Date
        INTO v_end_date
        FROM MEMBERSHIP
        WHERE Membership_ID = p_membership_id;
    END;

    IF v_end_date IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Membership not found';
    END IF;

    SET v_days = DATEDIFF(v_end_date, CURDATE());
    RETURN v_days;
END$$
DELIMITER ;

-- Execute Function 1
SELECT Membership_ID,
       CalculateRemainingDays(Membership_ID) AS Remaining_Days
FROM MEMBERSHIP
ORDER BY Membership_ID;


-- Function 2: Calculate Total Payment for a Membership
DELIMITER $$
CREATE FUNCTION CalculateTotalPayment(
    p_membership_id INT
)
RETURNS DECIMAL(10,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_exists INT DEFAULT 0;

    IF p_membership_id IS NULL OR p_membership_id <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid membership ID';
    END IF;

    SELECT COUNT(*)
    INTO v_exists
    FROM MEMBERSHIP
    WHERE Membership_ID = p_membership_id;

    IF v_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Membership not found';
    END IF;

    SELECT COALESCE(SUM(Amount), 0.00)
    INTO v_total
    FROM PAYMENT
    WHERE Membership_ID = p_membership_id;

    RETURN v_total;
END$$
DELIMITER ;

-- Execute Function 2
SELECT Membership_ID,
       CalculateTotalPayment(Membership_ID) AS Total_Payment
FROM MEMBERSHIP
ORDER BY Membership_ID;
