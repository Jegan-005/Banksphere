
USE BankSphereDB;

-- 1. Customer Sample Data
INSERT INTO Customer (FirstName, LastName, Email, NationalID)
VALUES
('Arun', 'Kumar', 'arun@gmail.com', 'NID001'),
('Priya', 'Sharma', 'priya@gmail.com', 'NID002'),
('Karthik', 'Rajan', 'karthik@gmail.com', 'NID003'),
('Divya', 'Mohan', 'divya@gmail.com', 'NID004'),
('Vijay', 'Kumar', 'vijay@gmail.com', 'NID005');

-- 2. Account Sample Data
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status)
VALUES
(1, 'Savings', 25000.00, '2026-01-10', 'Active'),
(2, 'Current', 50000.00, '2026-01-12', 'Active'),
(3, 'Savings', 15000.00, '2026-02-01', 'Active'),
(4, 'Savings', 32000.00, '2026-02-05', 'Active'),
(5, 'Current', 75000.00, '2026-02-10', 'Active');

-- 3. Transaction Sample Data
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID)
VALUES
(1, 'Deposit', 5000.00, '2026-04-10 10:30:00', NULL),
(2, 'Withdrawal', 2000.00, '2026-04-10 11:00:00', NULL),
(3, 'Deposit', 3000.00, '2026-04-11 09:15:00', NULL),
(4, 'Transfer', 1500.00, '2026-04-11 12:00:00', 5),
(5, 'Withdrawal', 4000.00, '2026-04-12 14:20:00', NULL);

-- 4. Branch Sample Data
INSERT INTO Branch (BranchName, City)
VALUES
('Main Branch', 'Coimbatore'),
('City Branch', 'Chennai'),
('Central Branch', 'Bangalore'),
('North Branch', 'Mumbai'),
('South Branch', 'Madurai');

-- 5. Card Sample Data
INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status)
VALUES
(1, '**** **** **** 1001', '2028-01-31', 'Active'),
(2, '**** **** **** 1002', '2028-02-28', 'Active'),
(3, '**** **** **** 1003', '2028-03-31', 'Active'),
(4, '**** **** **** 1004', '2028-04-30', 'Active'),
(5, '**** **** **** 1005', '2028-05-31', 'Active');

-- 6. FraudFlag Sample Data
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed)
VALUES
(1, 'Unusual deposit amount', '2026-04-10 10:35:00', FALSE),
(2, 'Repeated withdrawal attempt', '2026-04-10 11:05:00', FALSE),
(3, 'Suspicious transaction pattern', '2026-04-11 09:20:00', TRUE),
(4, 'Unusual fund transfer', '2026-04-11 12:05:00', FALSE),
(5, 'High value withdrawal', '2026-04-12 14:25:00', TRUE);
