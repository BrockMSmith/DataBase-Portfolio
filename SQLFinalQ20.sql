-- Routine 20: Customers Above Average Charges
USE EquipmentRentalDB;
GO

CREATE TABLE #CustomerCharges (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    TotalCharges DECIMAL(12,2)
);

INSERT INTO #CustomerCharges
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    COALESCE(SUM(ri.AgreedDailyRate * 
        CASE 
            WHEN DATEDIFF(DAY, r.StartDate, r.DueDate) < 1 THEN 1
            ELSE DATEDIFF(DAY, r.StartDate, r.DueDate)
        END), 0)
FROM Customers c
LEFT JOIN Rentals r ON c.CustomerID = r.CustomerID
LEFT JOIN RentalItems ri ON r.RentalID = ri.RentalID
GROUP BY c.CustomerID, c.FirstName, c.LastName;

SELECT * FROM #CustomerCharges
ORDER BY CustomerID;

SELECT *
FROM #CustomerCharges
WHERE TotalCharges > (
    SELECT AVG(TotalCharges)
    FROM #CustomerCharges
)
ORDER BY TotalCharges DESC;

DROP TABLE #CustomerCharges;
GO