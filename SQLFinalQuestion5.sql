-- Routine 05: Report Overdue Rentals

USE EquipmentRentalDB;
GO

SELECT
    c.FirstName,
    c.LastName,
    e.EquipmentName,
    r.DueDate,
    DATEDIFF(DAY, r.DueDate, '2026-12-14') AS DaysOverdue
FROM Rentals r
JOIN Customers c
    ON r.CustomerID = c.CustomerID
JOIN RentalItems ri
    ON r.RentalID = ri.RentalID
JOIN Equipment e
    ON ri.EquipmentID = e.EquipmentID
WHERE r.DueDate < '2026-12-14'
    AND r.ReturnDate IS NULL
ORDER BY r.DueDate;
GO