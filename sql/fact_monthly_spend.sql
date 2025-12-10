CREATE TABLE FactMonthlySpend (
    SpendID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    MonthlyAvgSpend DECIMAL(12,2),
    Month INT,
    Year INT
);
