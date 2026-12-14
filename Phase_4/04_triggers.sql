-- DBMS PROJECT: GYM MANAGEMENT SYSTEM
-- PHASE 4: TWO TRIGGERS
USE Gym_Management;

-- Trigger 1: Validate Membership Before Insert
DELIMITER $$
CREATE TRIGGER BeforeMembershipInsert
BEFORE INSERT ON MEMBERSHIP
FOR EACH ROW
BEGIN
    IF NEW.Start_Date IS NULL OR NEW.End_Date IS NULL
       OR NEW.End_Date < NEW.Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'End date cannot be earlier than start date';
    END IF;

    IF NEW.Status NOT IN ('Active', 'Expired', 'Suspended', 'Cancelled') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid membership status';
    END IF;
END$$
DELIMITER ;

-- Demonstrate successful automatic trigger execution
INSERT INTO MEMBERSHIP
    (Membership_ID, Member_ID, Plan_Type, Start_Date, End_Date, Status)
VALUES
    (305, 102, 'Monthly', CURDATE(),
     DATE_ADD(CURDATE(), INTERVAL 1 MONTH), 'Active');

-- Verify
SELECT * FROM MEMBERSHIP WHERE Membership_ID = 305;

-- Optional negative test (run separately; expected to fail)
INSERT INTO MEMBERSHIP
    (Membership_ID, Member_ID, Plan_Type, Start_Date, End_Date, Status)
VALUES
    (306, 102, 'Monthly', '2026-12-20', '2026-12-10', 'Active');


-- Trigger 2: Validate Payment Before Insert
DELIMITER $$
CREATE TRIGGER BeforePaymentInsert
BEFORE INSERT ON PAYMENT
FOR EACH ROW
BEGIN
    IF NEW.Amount IS NULL OR NEW.Amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount must be greater than zero';
    END IF;

    IF NEW.Payment_Date IS NULL OR NEW.Payment_Date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment date cannot be in the future';
    END IF;

    IF NEW.Payment_Method NOT IN ('Cash', 'Card', 'UPI', 'Bank Transfer') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment method';
    END IF;

    IF NEW.Status NOT IN ('Pending', 'Paid', 'Failed', 'Refunded') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment status';
    END IF;
END$$
DELIMITER ;

-- Demonstrate successful automatic trigger execution
INSERT INTO PAYMENT
    (Payment_ID, Membership_ID, Amount, Payment_Date,
     Payment_Method, Status)
VALUES
    (405, 301, 500.00, CURDATE(), 'Card', 'Paid');

-- Verify
SELECT * FROM PAYMENT WHERE Payment_ID = 405;

-- Optional negative test (run separately; expected to fail)
INSERT INTO PAYMENT
    (Payment_ID, Membership_ID, Amount, Payment_Date,
     Payment_Method, Status)
VALUES
    (406, 301, -100.00, CURDATE(), 'Cash', 'Paid');
