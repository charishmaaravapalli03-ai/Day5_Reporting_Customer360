-- Gold layer schema: fact & dimension examples for reporting
CREATE TABLE DimCustomerGold (
    CustomerID VARCHAR(50) PRIMARY KEY,
    FullName VARCHAR(200),
    City VARCHAR(100),
    DateOfBirth DATE,
    KYCStatus VARCHAR(50)
);

CREATE TABLE FactTransactionsGold (
    TransactionID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50),
    AccountID VARCHAR(50),
    Amount DECIMAL(18,2),
    TransactionType VARCHAR(50),
    Channel VARCHAR(50),
    TransactionDate DATETIME
);

CREATE TABLE FactAccountBalance (
    AccountBalanceID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID VARCHAR(50),
    AccountID VARCHAR(50),
    TotalBalance DECIMAL(18,2)
);
