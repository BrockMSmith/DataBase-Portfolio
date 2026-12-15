-- Routine 18: Classify Rental Status
USE EquipmentRentalDB;
GO

SELECT
    r.RentalID,
    c.FirstName,
    c.LastName,
    r.StartDate,
    r.DueDate,
    r.ReturnDate,
    CASE
        WHEN r.ReturnDate IS NOT NULL AND r.ReturnDate <= r.DueDate
            THEN 'Returned On Time'
        WHEN r.ReturnDate IS NOT NULL AND r.ReturnDate > r.DueDate
            THEN 'Returned Late'
        WHEN r.ReturnDate IS NULL AND r.DueDate < '2026-12-14'
            THEN 'Overdue'
        ELSE 'Open'
    END AS RentalStatus
FROM Rentals r
JOIN Customers c ON r.CustomerID = c.CustomerID
ORDER BY r.RentalID;
GO