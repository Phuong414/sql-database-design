-- use your unit code followed by your student ID number. 
-- For example, if you are enrolled in COMP2350, and your student ID number is 123456
-- then, replace XXX with COMP2350_123456

-- Part A: Database Programming and Implementation 
-- Task 1: Create and INSERT data using provided sql file. 
DROP TABLE IF EXISTS fee;
DROP TABLE IF EXISTS registration;
DROP TABLE IF EXISTS unitgrade;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS unit;
-- Create table for storing student information
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    is_current ENUM('YES', 'NO') DEFAULT 'YES'
);

-- Create table for storing courses information
CREATE TABLE Unit (
    unit_code VARCHAR(15) PRIMARY KEY,
    unit_name VARCHAR(100),
    is_advanced ENUM('YES', 'NO') DEFAULT 'NO',
    enrollment INT DEFAULT 0,
    registration_date DATE
);

-- Create table for storing registrations (student-unit relationship)   
-- Update on 03/10/2024: added new column no_penlty_deadline. See ilearn announcement on 03/10/2024
-- Update on 07/10/2024: added new columns droped_out_date and status. 
CREATE TABLE Registration (
    student_id INT,
    unit_code VARCHAR(15),
    semester varchar(15),
    registration_date DATE,
    no_penalty_deadline DATE, 
    dropped_out_date DATE,
    status ENUM('active', 'dropped_with_penalty', 'dropped_without_penalty') DEFAULT 'active',  -- Newly added column
    PRIMARY KEY (student_id, unit_code, semester),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (unit_code) REFERENCES Unit(unit_code)
);


-- Create table for storing student grades
-- Update on 07/10/2024: added new column status.
CREATE TABLE UnitGrade (
    student_id INT,
    unit_code VARCHAR(15),
    semester VARCHAR(15),
    marks DECIMAL(5, 2),
    status ENUM('active', 'dropped') DEFAULT 'active', 
    PRIMARY KEY (student_id, unit_code, semester),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (unit_code) REFERENCES Unit(unit_code)
);

-- Create table for storing fee information
CREATE TABLE Fee (
    student_id INT,
    semester varchar(15),
    fee_amount DECIMAL(10, 2),
    status ENUM('paid', 'unpaid') DEFAULT 'unpaid',
    description VARCHAR(255),
    PRIMARY KEY (student_id, semester),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);


-- Insert data into Student table
INSERT INTO Student (student_id, student_name, is_current) VALUES
(10001, 'Alice Smith', 'YES'),
(10002, 'Bob Johnson', 'YES'),
(10003, 'Charlie Brown', 'NO'),
(10004, 'David Wilson', 'YES'),
(10005, 'Emily Davis', 'NO'),
(10006, 'Frank Miller', 'YES'),
(10007, 'Grace Hall', 'YES'),
(10008, 'Hannah Lewis', 'YES'),
(10009, 'Ian Walker', 'NO'),
(10010, 'Julia Young', 'YES'),
(10011, 'Kevin Harris', 'YES'),
(10012, 'Lily Martin', 'YES'),
(10013, 'Mason White', 'NO'),
(10014, 'Nina Clark', 'YES'),
(10015, 'Oliver King', 'YES'),
(10016, 'Paul Scott', 'YES'),
(10017, 'Quinn Green', 'NO'),
(10018, 'Rachel Adams', 'YES'),
(10019, 'Samuel Turner', 'YES'),
(10020, 'Tina Baker', 'YES');


-- Insert data into Unit table
INSERT INTO Unit (unit_code, unit_name, is_advanced, enrollment, registration_date) VALUES
('IT101', 'Introduction to Programming', 'NO', 40, '2023-02-20'),
('IT102', 'Data Structures', 'NO', 35, '2023-02-20'),
('IT103', 'Database Systems', 'NO', 30, '2023-02-20'),
('IT401', 'Advanced Algorithms', 'YES', 20, '2023-02-20'),
('IT402', 'Machine Learning', 'YES', 25, '2023-02-20'),
('IT403', 'AI in Business', 'YES', 15, '2023-02-20'),
('IT404', 'Cybersecurity', 'YES', 18, '2023-02-20'),
('IT105', 'Operating Systems', 'NO', 30, '2023-02-20'),
('IT106', 'Web Development', 'NO', 28, '2023-02-20'),
('IT405', 'Cloud Computing', 'YES', 12, '2023-02-20');

-- Insert data into Registration table. 
-- Update on 07/10/2024: added data for new columns, droped_out_date and status. Also, updated no_penalty_deadline data
INSERT INTO Registration (student_id, unit_code, semester, registration_date, no_penalty_deadline, dropped_out_date, status) VALUES
(10001, 'IT101', '2023S1', '2023-01-15', '2023-02-12', NULL, 'active'), 
(10001, 'IT102', '2023S1', '2023-01-15', '2023-02-12', NULL, 'active'), 
(10002, 'IT103', '2023S1', '2023-01-16', '2023-02-13', NULL, 'active'), 
(10002, 'IT105', '2023S1', '2023-01-16', '2023-02-13', '2023-02-10', 'dropped_without_penalty'), 
(10003, 'IT101', '2023S1', '2023-01-17', '2023-02-12', '2023-02-15', 'dropped_with_penalty'), 
(10003, 'IT401', '2023S1', '2023-01-17', '2023-02-14', NULL, 'active'), 
(10004, 'IT402', '2023S1', '2023-01-18', '2023-02-15', NULL, 'active'), 
(10004, 'IT403', '2023S1', '2023-01-18', '2023-02-15', NULL, 'active'), 
(10005, 'IT404', '2023S1', '2023-01-19', '2023-02-16', NULL, 'active'), 
(10005, 'IT102', '2023S1', '2023-01-19', '2023-02-12', '2023-02-20', 'dropped_with_penalty'), 
(10006, 'IT401', '2023S2', '2023-06-10', '2023-07-08', NULL, 'active'), 
(10006, 'IT105', '2023S2', '2023-06-10', '2023-07-08', NULL, 'active'), 
(10007, 'IT402', '2023S2', '2023-06-11', '2023-07-09', NULL, 'active'), 
(10007, 'IT101', '2023S2', '2023-06-11', '2023-07-09', NULL, 'active'), 
(10008, 'IT403', '2023S2', '2023-06-12', '2023-07-10', NULL, 'active'), 
(10008, 'IT102', '2023S2', '2023-06-12', '2023-07-10', '2023-07-15', 'dropped_with_penalty'), 
(10009, 'IT404', '2023S2', '2023-06-13', '2023-07-11', NULL, 'active'), 
(10009, 'IT103', '2023S2', '2023-06-13', '2023-07-11', NULL, 'active'), 
(10010, 'IT401', '2023S2', '2023-06-14', '2023-07-08', NULL, 'active'), 
(10010, 'IT405', '2023S2', '2023-06-14', '2023-07-08', NULL, 'active'), 
(10011, 'IT101', '2024S1', '2024-01-10', '2024-02-10', NULL, 'active'), 
(10011, 'IT402', '2024S1', '2024-01-10', '2024-02-07', NULL, 'active'), 
(10012, 'IT403', '2024S1', '2024-01-11', '2024-02-11', '2024-02-10', 'dropped_with_penalty'), 
(10012, 'IT102', '2024S1', '2024-01-11', '2024-02-11', NULL, 'active'), 
(10013, 'IT105', '2024S1', '2024-01-12', '2024-02-09', NULL, 'active'), 
(10013, 'IT404', '2024S1', '2024-01-12', '2024-02-09', NULL, 'active'), 
(10014, 'IT101', '2024S1', '2024-01-13', '2024-02-10', '2024-02-12', 'dropped_with_penalty'), 
(10014, 'IT405', '2024S1', '2024-01-13', '2024-02-10', NULL, 'active'), 
(10015, 'IT102', '2024S1', '2024-01-14', '2024-02-11', '2024-02-01', 'dropped_without_penalty'), 
(10015, 'IT403', '2024S1', '2024-01-14', '2024-02-11', NULL, 'active'), 
(10016, 'IT401', '2024S1', '2024-01-15', '2024-02-07', NULL, 'active'), 
(10016, 'IT103', '2024S1', '2024-01-15', '2024-02-12', '2024-02-10', 'dropped_without_penalty'), 
(10017, 'IT102', '2024S2', '2024-06-01', '2024-06-29', NULL, 'active'), 
(10017, 'IT404', '2024S2', '2024-06-01', '2024-06-29', NULL, 'active'), 
(10018, 'IT101', '2024S2', '2024-06-02', '2024-06-30', NULL, 'active'), 
(10018, 'IT401', '2024S2', '2024-06-02', '2024-06-30', NULL, 'active'), 
(10019, 'IT105', '2024S2', '2024-06-03', '2024-07-01', NULL, 'active'), 
(10019, 'IT402', '2024S2', '2024-06-03', '2024-07-01', NULL, 'active'), 
(10020, 'IT403', '2024S2', '2024-06-04', '2024-07-02', NULL, 'active'), 
(10020, 'IT101', '2024S2', '2024-06-04', '2024-06-30', NULL, 'active');


-- Insert data into UnitGrade table with semester, marks, and status (active or dropped)
-- Update on 07/10/2024: added data for new column status and updated marks for dropped units
INSERT INTO UnitGrade (student_id, unit_code, semester, marks, status) VALUES
(10001, 'IT101', '2023S1', 75.00, 'active'),
(10001, 'IT102', '2023S1', 65.00, 'active'),
(10002, 'IT103', '2023S1', 85.50, 'active'),
(10002, 'IT105', '2023S1', NULL, 'dropped'),
(10003, 'IT101', '2023S1', NULL, 'dropped'),
(10003, 'IT401', '2023S1', NULL, 'dropped'),
(10004, 'IT402', '2023S1', 55.00, 'active'),
(10004, 'IT403', '2023S1', 92.00, 'active'),
(10005, 'IT404', '2023S1', 50.00, 'active'), 
(10005, 'IT102', '2023S1', NULL, 'dropped'),
(10006, 'IT401', '2023S2', 47.00, 'active'),  
(10006, 'IT105', '2023S2', 60.00, 'active'),
(10007, 'IT402', '2023S2', 88.00, 'active'),
(10007, 'IT101', '2023S2', 30.00, 'active'), 
(10008, 'IT403', '2023S2', 90.00, 'active'),
(10008, 'IT102', '2023S2', NULL, 'dropped'), 
(10009, 'IT404', '2023S2', 40.00, 'active'),
(10009, 'IT103', '2023S2', 55.00, 'active'),
(10010, 'IT401', '2023S2', 85.00, 'active'),
(10010, 'IT405', '2023S2', 32.00, 'active'), 
(10011, 'IT101', '2024S1', 75.00, 'active'),
(10011, 'IT402', '2024S1', 65.00, 'active'),
(10012, 'IT403', '2024S1', NULL, 'dropped'), 
(10012, 'IT102', '2024S1', 70.00, 'active'),
(10013, 'IT105', '2024S1', 85.00, 'active'),
(10013, 'IT404', '2024S1', 48.00, 'active'),
(10014, 'IT101', '2024S1', NULL, 'dropped'), 
(10014, 'IT405', '2024S1', 88.00, 'active'),
(10015, 'IT102', '2024S1', NULL, 'dropped'), 
(10015, 'IT403', '2024S1', 90.00, 'active'),
(10016, 'IT401', '2024S1', 75.00, 'active'),
(10016, 'IT103', '2024S1', NULL, 'dropped'),  
(10017, 'IT102', '2024S2', 70.00, 'active'),
(10017, 'IT404', '2024S2', 68.00, 'active'),
(10018, 'IT101', '2024S2', 60.00, 'active'),
(10018, 'IT401', '2024S2', 80.00, 'active'),
(10019, 'IT105', '2024S2', 82.00, 'active'),
(10019, 'IT402', '2024S2', 90.00, 'active'),
(10020, 'IT403', '2024S2', 94.00, 'active'),
(10020, 'IT101', '2024S2', 78.00, 'active');


-- Insert data into Fee table
-- Update on 07/10/2024: updated data for fee_amount column 
INSERT INTO Fee (student_id, semester, fee_amount, status, description) VALUES
(10001, '2023S1', 6500.00, 'PAID', 'Tuition Fee'),
(10001, '2023S2', 7500.00, 'UNPAID', 'Tuition Fee'),
(10002, '2023S1', 8500.00, 'PAID', 'Tuition Fee'),
(10002, '2023S2', 6500.00, 'PAID', 'Tuition Fee'),
(10003, '2023S1', 7500.00, 'UNPAID', 'Tuition Fee'),
(10003, '2023S2', 7500.00, 'UNPAID', 'Tuition Fee'),
(10004, '2023S1', 8500.00, 'PAID', 'Tuition Fee'),
(10004, '2023S2', 7500.00, 'PAID', 'Tuition Fee'),
(10005, '2023S1', 6500.00, 'UNPAID', 'Tuition Fee'),
(10005, '2023S2', 6500.00, 'PAID', 'Late Unit Enrollment Fee'),
(10006, '2023S2', 7500.00, 'PAID', 'Tuition Fee'),
(10006, '2024S1', 7500.00, 'PAID', 'Tuition Fee'),
(10007, '2023S2', 7500.00, 'UNPAID', 'Tution Fee'),
(10007, '2024S1', 6500.00, 'PAID', 'Tuition Fee'),
(10008, '2023S2', 6500.00, 'PAID', 'Tuition Fee'),
(10008, '2024S1', 8500.00, 'UNPAID', 'Dropped Unit Penalty'),
(10009, '2023S2', 6500.00, 'UNPAID', 'Tuition Fee'),
(10009, '2024S1', 7500.00, 'PAID', 'Tuition Fee'),
(10010, '2023S2', 6500.00, 'PAID', 'Tuition Fee'),
(10010, '2024S1', 8500.00, 'PAID', 'Tuition Fee'),
(10011, '2024S1', 6500.00, 'PAID', 'Tuition Fee'),
(10011, '2024S2', 7500.00, 'UNPAID', 'Tution Fee'),
(10012, '2024S1', 6500.00, 'PAID', 'Tuition Fee'),
(10012, '2024S2', 6500.00, 'PAID', 'Tuition Fee'),
(10013, '2024S1', 6500.00, 'PAID', 'Tuition Fee'),
(10013, '2024S2', 7500.00, 'UNPAID', 'Late Unit Enrollment Fee'),
(10014, '2024S1', 7500.00, 'PAID', 'Tuition Fee'),
(10014, '2024S2', 8500.00, 'PAID', 'Dropped Unit Penalty'),
(10015, '2024S1', 7500.00, 'UNPAID', 'Tuition Fee'),
(10015, '2024S2', 6500.00, 'UNPAID', 'Tution Fee'),
(10016, '2024S1', 7500.00, 'PAID', 'Tuition Fee'),
(10016, '2024S2', 7500.00, 'UNPAID', 'Dropped Unit Penalty'),
(10017, '2024S2', 7500.00, 'PAID', 'Tuition Fee'),
(10017, '2023S2', 6500.00, 'UNPAID', 'Late Unit Enrollment Fee'),
(10018, '2024S2', 7500.00, 'PAID', 'Tuition Fee'),
(10018, '2023S2', 6500.00, 'UNPAID', 'Dropped Unit Penalty'),
(10019, '2024S2', 8500.00, 'PAID', 'Tuition Fee'),
(10019, '2023S2', 7500.00, 'PAID', 'Tution Fee'),
(10020, '2024S2', 7500.00, 'UNPAID', 'Dropped Unit Penalty'),
(10020, '2023S2', 8500.00, 'PAID', 'Tuition Fee');



-- insert some extra data
INSERT INTO Student (student_id, student_name, is_current)
VALUES (10022, 'John Doe', 'YES');

INSERT INTO fee (student_id, semester, fee_amount, status, description) 
VALUES 
    (10022, '2023S2', 6500.00, 'UNPAID', 'Tuition Fee'),
    (10022, '2024S1', 1000.00, 'UNPAID', 'Dropped Unit Penalty');
    
INSERT INTO UnitGrade (student_id, unit_code, semester, marks, status) 
VALUES (10022, 'IT402', '2024S1', 40, 'active'), 
       (10022, 'IT403', '2023S2', 30, 'dropped');

    
-- Task 2: Check the BR regarding the requirement for identifying the penalties for late payment and dropped units.
DELIMITER //
DROP FUNCTION IF EXISTS Calculate_Total_Outstanding_Balance;
CREATE FUNCTION Calculate_Total_Outstanding_Balance (in_student_id INT)
RETURNS DECIMAL (10,2)
DETERMINISTIC
BEGIN
	DECLARE total_balance DECIMAL (10,2) DEFAULT 0;
    
    SELECT CASE
		WHEN SUM(fee_amount) IS NULL THEN 0
        ELSE SUM(fee_amount)
	END
    INTO total_balance
    FROM fee
    WHERE student_id = in_student_id AND status = 'unpaid';
    
    RETURN total_balance;
END //
DELIMITER ;



-- Task 3: This deals with the enrolment process which requires BR2, BR4, and BR6 to be implemented. Don't forget about the Error handler.
DELIMITER //
DROP PROCEDURE IF EXISTS register_unit;
CREATE PROCEDURE register_unit(
    IN in_student_id INT,
    IN in_unit_code VARCHAR(15),
    IN in_semester VARCHAR(15),
    IN in_dropped_out_date DATE,
    IN in_registration_date DATE,
    IN in_no_penalty_deadline DATE)
BEGIN
    DECLARE outstanding_balance DECIMAL (10,2);
    DECLARE failed_units_count INT;
    DECLARE student_no_penalty_deadline DATE;
    DECLARE dropped_unit_penalty DECIMAL(10,2) DEFAULT 600;
    DECLARE student_is_advanced ENUM('YES', 'NO') DEFAULT 'NO';
    
    START TRANSACTION;
    
    SELECT IFNULL(SUM(fee_amount),0) INTO outstanding_balance
    FROM fee
    WHERE student_id = in_student_id 
    AND status = 'UNPAID'
    AND semester < in_semester;
    
	SELECT 'Outstanding balance after first check:', outstanding_balance;
    
    

	-- BR6: Check for more than 2 failed units
    
    
    SELECT COUNT(*) INTO failed_units_count
    FROM UnitGrade
    WHERE student_id = in_student_id AND marks < 50;
    
    -- Check if the unit is advanced
    SELECT is_advanced INTO student_is_advanced
    FROM Unit 
    WHERE unit_code = in_unit_code;
    
    
    -- Prevent registration if the unit is advanced and the student either has an outstanding balance or more than 2 failed units
    IF student_is_advanced = 'YES' AND (outstanding_balance>0 OR failed_units_count > 2) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot register for advanced units: Outstanding balance or more than 2 failed units.';
    END IF;
    -- BR2: Check for outstanding balance from previous semester
    IF outstanding_balance > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot register: Outstanding balance from a previous semester.';
    END IF;
    
    
	
    SELECT 'Outstanding balance after BR2 check:', outstanding_balance;
    
    -- BR4: Automatically apply penalty for dropped units after no-penalty deadline
    SELECT in_no_penalty_deadline INTO student_no_penalty_deadline
    FROM Registration
    WHERE student_id = in_student_id 
    AND unit_code = in_unit_code 
    AND semester = in_semester;

    IF in_dropped_out_date > student_no_penalty_deadline THEN
		IF student_is_advanced = 'YES' THEN
			SET dropped_unit_penalty = 600;
		ELSE
			SET dropped_unit_penalty = 400;
		END IF;
        -- Update the outstanding balance by adding the dropped unit penalty
    UPDATE fee
    SET fee_amount = fee_amount + dropped_unit_penalty
    WHERE student_id = in_student_id 
    AND semester = in_semester 
    AND status = 'UNPAID';
    
    -- Recalculate the outstanding balance after applying the penalty
    SELECT SUM(fee_amount) INTO outstanding_balance
    FROM fee
    WHERE student_id = in_student_id 
    AND status = 'UNPAID';

ELSE 
    -- No penalty if dropped before the no-penalty deadline
    SET dropped_unit_penalty = 0;
END IF;
     -- Recalculate the outstanding balance after applying the penalty
    SELECT SUM(fee_amount) INTO outstanding_balance
    FROM fee
    WHERE student_id = in_student_id 
    AND status = 'UNPAID';
        
    -- Check if there is still an outstanding balance after the penalty
    IF outstanding_balance > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot register: Outstanding balance due to dropped unit penalty.';
    ELSE
        -- Register the student if there is no outstanding balance
        INSERT INTO Registration (student_id, unit_code, semester, registration_date, no_penalty_deadline, dropped_out_date, status)
        VALUES (in_student_id, in_unit_code, in_semester, in_registration_date, in_no_penalty_deadline, in_dropped_out_date, 'active');
        
        -- Announce successful registration
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Successfully registered!';
    END IF;
    COMMIT;
END //
DELIMITER ;
        


-- Task 5: Test Plan for Task 2 and Task 3.  You may have to INSERT more data to verify the correctness and completeness of these tasks. 
-- PART 2:
-- Scenario 1: 
SELECT Calculate_Total_Outstanding_Balance (10006);

-- Scenario 2: 
SELECT Calculate_Total_Outstanding_Balance (10003);

-- Scenario 3:


-- Running the test
SELECT Calculate_Total_Outstanding_Balance(10022); -- Expected: 7500.00 (6500 + 1000)

-- Scenario 4:
SELECT Calculate_Total_Outstanding_Balance(10011);

-- Scenario 5: 
SELECT Calculate_Total_Outstanding_Balance(10017);

-- PART 3:

-- Scenario 1:
CALL register_unit(10002, 'IT106', '2025S1', NULL, '2024-07-01', '2024-08-01');

-- Scenario 2:

-- Run the stored procedure for registering to an advanced unit
CALL register_unit(10022, 'IT405', '2025S1', NULL, '2024-07-01', '2024-08-01');

-- Scenario 3:
CALL register_unit(10011, 'IT401', '2025S1', NULL, '2024-07-01', '2024-08-01');

