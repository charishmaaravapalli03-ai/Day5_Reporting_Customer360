CREATE OR ALTER VIEW vw_Customer360 AS
SELECT
    c.CustomerID,
    c.FullName,
    c.City,
    c.Age,
    c.KYCStatus,
    b.TotalBalance,
    m.MonthlyAvgSpend,
    l.TotalLoanExposure,
    act.LastLoginDevice,
    act.LastLoginLocation,
    f.FraudScore
FROM DimCustomer c
LEFT JOIN FactAccountBalance b ON c.CustomerID = b.CustomerID
LEFT JOIN FactMonthlySpend m ON c.CustomerID = m.CustomerID
LEFT JOIN FactLoanSummary l ON c.CustomerID = l.CustomerID
LEFT JOIN FactCustomerActivity act ON c.CustomerID = act.CustomerID
LEFT JOIN FactFraudScore f ON c.CustomerID = f.CustomerID;
