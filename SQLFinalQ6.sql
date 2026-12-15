-- Routine 06: Identify Repeat Customers

USE EquipmentRentalDB;
GO

SELECT
    c.FirstName,
    c.LastName,
    COUNT(DISTINCT r.RentalID) AS RentalCount,
    SUM(ri.AgreedDailyRate *
        CASE
            WHEN DATEDIFF(DAY, r.StartDate, r.DueDate) < 1 THEN 1
            ELSE DATEDIFF(DAY, r.StartDate, r.DueDate)
        END) AS TotalCharges
FROM Customers c
JOIN Rentals r
    ON c.CustomerID = r.CustomerID
JOIN RentalItems ri
    ON r.RentalID = ri.RentalID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(DISTINCT r.RentalID) >= 3
ORDER BY RentalCount DESC;
GO