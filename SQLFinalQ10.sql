-- Routine 10: Highest-Earning Equipment

USE EquipmentRentalDB;
GO

SELECT TOP 3
    e.EquipmentName,
    c.CategoryName,
    COUNT(ri.RentalItemID) AS RentalAppearances,
    SUM(
        ri.AgreedDailyRate *
        CASE
            WHEN DATEDIFF(DAY, r.StartDate, r.DueDate) < 1
                THEN 1
            ELSE DATEDIFF(DAY, r.StartDate, r.DueDate)
        END
    ) AS TotalCharges
FROM Equipment e
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
JOIN RentalItems ri
    ON e.EquipmentID = ri.EquipmentID
JOIN Rentals r
    ON ri.RentalID = r.RentalID
GROUP BY
    e.EquipmentID,
    e.EquipmentName,
    c.CategoryName
ORDER BY
    TotalCharges DESC,
    e.EquipmentName ASC;
GO