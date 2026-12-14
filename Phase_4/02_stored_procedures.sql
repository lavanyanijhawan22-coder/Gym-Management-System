-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 4: TWO STORED PROCEDURES
USE Gym_Management;

-- Stored Procedure 1: Add New Membership
DELIMITER $$
CREATE PROCEDURE AddNewMembership(
    IN p_membership_id INT,
    IN p_member_id INT,
    IN p_plan_type VARCHAR(30),
    IN p_start_date DATE,
    IN p_end_date DATE,
    IN p_status VARCHAR(20),
    OUT p_result VARCHAR(255)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_result = 'Membership was not added';

    IF p_start_date IS NULL OR p_end_date IS NULL
       OR p_end_date < p_start_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid membership dates';
    END IF;

    IF p_status NOT IN ('Active', 'Expired', 'Suspended', 'Cancelled') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid membership status';
    END IF;

    START TRANSACTION;

    INSERT INTO MEMBERSHIP
        (Membership_ID, Member_ID, Plan_Type,
         Start_Date, End_Date, Status)
    VALUES
        (p_membership_id, p_member_id, p_plan_type,
         p_start_date, p_end_date, p_status);

    COMMIT;
    SET p_result = 'Membership added successfully';
END$$
DELIMITER ;

-- Execute and verify Stored Procedure 1
SET @membership_message = '';
CALL AddNewMembership(
    304, 101, 'Monthly',
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 MONTH),
    'Active', @membership_message
);
SELECT @membership_message AS Result;
SELECT * FROM MEMBERSHIP WHERE Membership_ID = 304;


-- Stored Procedure 2: Record Membership Payment
DELIMITER $$
CREATE PROCEDURE RecordMembershipPayment(
    IN p_payment_id INT,
    IN p_membership_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_payment_date DATE,
    IN p_payment_method VARCHAR(25),
    IN p_status VARCHAR(20),
    OUT p_result VARCHAR(255)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_result = 'Payment was not recorded';

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount must be greater than zero';
    END IF;

    IF p_payment_date IS NULL OR p_payment_date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment date';
    END IF;

    IF p_payment_method NOT IN ('Cash', 'Card', 'UPI', 'Bank Transfer') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment method';
    END IF;

    IF p_status NOT IN ('Pending', 'Paid', 'Failed', 'Refunded') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment status';
    END IF;

    START TRANSACTION;

    INSERT INTO PAYMENT
        (Payment_ID, Membership_ID, Amount, Payment_Date,
         Payment_Method, Status)
    VALUES
        (p_payment_id, p_membership_id, p_amount, p_payment_date,
         p_payment_method, p_status);

    COMMIT;
    SET p_result = 'Payment recorded successfully';
END$$
DELIMITER ;

-- Execute and verify Stored Procedure 2
SET @payment_message = '';
CALL RecordMembershipPayment(
    404, 304, 1500.00, CURDATE(),
    'UPI', 'Paid', @payment_message
);
SELECT @payment_message AS Result;
SELECT * FROM PAYMENT WHERE Payment_ID = 404;
