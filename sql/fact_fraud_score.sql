CREATE TABLE FactFraudScore (
    FraudScoreID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    FraudScore INT,
    LastUpdated DATETIME DEFAULT GETDATE()
);
