
CREATE DATABASE IF NOT EXISTS BankSphereDB;
USE BankSphereDB;

-- 1. Customer Table
CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    NationalID VARCHAR(30) UNIQUE
);

-- 2. Account Table
CREATE TABLE IF NOT EXISTS Account (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(15,2) CHECK (Balance >= 0),
    OpenedDate DATE,
    Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- 3. Transaction Table
CREATE TABLE IF NOT EXISTS `Transaction` (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType VARCHAR(20),
    Amount DECIMAL(15,2) CHECK (Amount > 0),
    TransactionDate DATETIME,
    RelatedAccountID INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

-- 4. Branch Table
CREATE TABLE IF NOT EXISTS Branch (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100),
    City VARCHAR(50)
);

-- 5. Card Table
CREATE TABLE IF NOT EXISTS Card (
    CardID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    CardNumberMasked VARCHAR(20),
    ExpiryDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

-- 6. FraudFlag Table
CREATE TABLE IF NOT EXISTS FraudFlag (
    FlagID INT AUTO_INCREMENT PRIMARY KEY,
    TransactionID INT NOT NULL,
    Reason VARCHAR(200),
    FlaggedOn DATETIME,
    Reviewed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (TransactionID) REFERENCES `Transaction`(TransactionID)
);
