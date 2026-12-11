
USE BankSphereDB;

-- =====================================
-- 1. CUSTOMER - UNIQUE EMAIL TEST
-- =====================================

-- Valid: New email and NationalID
INSERT INTO Customer (FirstName, LastName, Email, NationalID)
VALUES ('Test', 'User', 'testuser@gmail.com', 'NID011');

-- Invalid: Duplicate Email
INSERT INTO Customer (FirstName, LastName, Email, NationalID)
VALUES ('Demo', 'User', 'testuser@gmail.com', 'NID012');


-- =====================================
-- 2. CUSTOMER - UNIQUE NATIONALID TEST
-- =====================================

-- Valid: New NationalID
INSERT INTO Customer (FirstName, LastName, Email, NationalID)
VALUES ('Demo1', 'Kumar', 'demo1@gmail.com', 'NID013');

-- Invalid: Duplicate NationalID
INSERT INTO Customer (FirstName, LastName, Email, NationalID)
VALUES ('Demo2', 'Kumar', 'demo2@gmail.com', 'NID013');


-- =====================================
-- 3. ACCOUNT - CHECK CONSTRAINT TEST
-- =====================================

-- Valid: Non-negative balance
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate)
VALUES (1, 'Savings', 10000.00, '2026-04-15');

-- Invalid: Negative balance
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate)
VALUES (1, 'Savings', -5000.00, '2026-04-15');


-- =====================================
-- 4. ACCOUNT - DEFAULT CONSTRAINT TEST
-- =====================================

-- Valid: Status omitted; expected default Active
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate)
VALUES (2, 'Savings', 15000.00, '2026-04-16');


-- =====================================
-- 5. ACCOUNT - FOREIGN KEY TEST
-- =====================================

-- Valid: Existing CustomerID
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate)
VALUES (1, 'Checking', 20000.00, '2026-04-17');

-- Invalid: Non-existing CustomerID
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate)
VALUES (999, 'Savings', 5000.00, '2026-04-17');


-- =====================================
-- 6. TRANSACTION - CHECK CONSTRAINT TEST
-- =====================================

-- Valid: Positive amount
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate)
VALUES (1, 'Deposit', 2500.00, NOW());

-- Invalid: Negative amount
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate)
VALUES (1, 'Deposit', -500.00, NOW());


-- =====================================
-- 7. TRANSACTION - FOREIGN KEY TEST
-- =====================================

-- Valid: Existing AccountID
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate)
VALUES (1, 'Deposit', 1000.00, NOW());

-- Invalid: Non-existing AccountID
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate)
VALUES (999, 'Deposit', 1000.00, NOW());


-- =====================================
-- 8. CARD - FOREIGN KEY TEST
-- =====================================

-- Valid: Existing AccountID
INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status)
VALUES (1, '**** **** **** 2021', '2029-12-31', 'Active');

-- Invalid: Non-existing AccountID
INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status)
VALUES (999, '**** **** **** 2022', '2029-12-31', 'Active');


-- =====================================
-- 9. FRAUDFLAG - FOREIGN KEY TEST
-- =====================================

-- Valid: Existing TransactionID
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn)
VALUES (1, 'Unusual transaction activity', NOW());

-- Invalid: Non-existing TransactionID
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn)
VALUES (999, 'Suspicious transaction', NOW());


-- =====================================
-- 10. FRAUDFLAG - DEFAULT CONSTRAINT TEST
-- =====================================

-- Valid: Reviewed omitted; expected default FALSE
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn)
VALUES (1, 'Default value verification', NOW());
