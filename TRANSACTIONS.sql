CREATE SCHEMA UNIVERSITY_DB;
USE UNIVERSITY_DB;

-- A) Create table UniversityAccounts
-- CHECK constraint ensures balance cannot be negative
CREATE TABLE UniversityAccounts (
account_id INT PRIMARY KEY,
holder_name VARCHAR(50),
balance INT CHECK (balance >= 0)
);

-- Insert given records into the table
INSERT INTO UniversityAccounts VALUES (301,'Priya',12000);
INSERT INTO UniversityAccounts VALUES (302,'Aravind',7000);
INSERT INTO UniversityAccounts VALUES (303,'Sneha',9000);

-- Display the table
SELECT * FROM UniversityAccounts;

-- B) 
-- Start a transaction to transfer money
START TRANSACTION;

-- Deduct ₹1500 from account 301
UPDATE UniversityAccounts
SET balance = balance - 1500
WHERE account_id = 301;

-- Add ₹1500 to account 302
UPDATE UniversityAccounts
SET balance = balance + 1500
WHERE account_id = 302;

-- Save the transaction permanently
COMMIT;

-- Display updated balances
SELECT * FROM UniversityAccounts; 

-- C)
-- Create stored procedure to transfer money between accounts
DELIMITER //

CREATE PROCEDURE TransferAmountProc(
IN sender INT,
IN receiver INT,
IN amount INT
)
BEGIN

-- Variable to store sender balance
DECLARE current_balance INT;

-- Start transaction
START TRANSACTION;

-- Get sender balance
SELECT balance INTO current_balance
FROM UniversityAccounts
WHERE account_id = sender;

-- Check if sufficient balance exists
IF current_balance >= amount THEN

-- Deduct amount from sender
UPDATE UniversityAccounts
SET balance = balance - amount
WHERE account_id = sender;

-- Add amount to receiver
UPDATE UniversityAccounts
SET balance = balance + amount
WHERE account_id = receiver;

-- Save transaction
COMMIT;

ELSE

-- Cancel transaction if balance insufficient
ROLLBACK;

END IF;

END //

DELIMITER ;

-- D) -- Start transaction
START TRANSACTION;

-- Attempt to deduct ₹4000 from account 303
UPDATE UniversityAccounts
SET balance = balance - 4000
WHERE account_id = 303;

SELECT * FROM UniversityAccounts;

-- Cancel the transaction
ROLLBACK;

-- Display table to show balance unchanged
SELECT * FROM UniversityAccounts;

-- E)
-- Start transaction
START TRANSACTION;

-- Deduct ₹800 from account 301
UPDATE UniversityAccounts
SET balance = balance - 800
WHERE account_id = 301;

-- Create a savepoint
SAVEPOINT sp1;

-- Deduct ₹600 from account 302
UPDATE UniversityAccounts
SET balance = balance - 600
WHERE account_id = 302;

-- Rollback to savepoint (undo second deduction)
ROLLBACK TO sp1;

-- Commit remaining change
COMMIT;

-- Display final balances
SELECT * FROM UniversityAccounts;