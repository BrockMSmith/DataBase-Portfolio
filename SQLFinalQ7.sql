-- Routine 07: Insert Category, Equipment, and Rental

USE EquipmentRentalDB;
GO

INSERT INTO EquipmentCategories (CategoryName)
VALUES ('Outdoor Recreation');

DECLARE @CategoryID INT = SCOPE_IDENTITY();

INSERT INTO Equipment (EquipmentName, CategoryID, DailyRate)
VALUES ('Camping Tent', @CategoryID, 35.00);

DECLARE @EquipmentID1 INT = SCOPE_IDENTITY();

INSERT INTO Equipment (EquipmentName, CategoryID, DailyRate)
VALUES ('Kayak', @CategoryID, 50.00);

DECLARE @EquipmentID2 INT = SCOPE_IDENTITY();

INSERT INTO Rentals (CustomerID, StartDate, DueDate, ReturnDate)
VALUES (1, '2026-12-15', '2026-12-18', NULL);

DECLARE @RentalID INT = SCOPE_IDENTITY();

INSERT INTO RentalItems (RentalID, EquipmentID, AgreedDailyRate)
VALUES
(@RentalID, @EquipmentID1, 35.00),
(@RentalID, @EquipmentID2, 50.00);

SELECT
    r.RentalID,
    c.FirstName,
    c.LastName,
    e.EquipmentName,
    ec.CategoryName,
    ri.AgreedDailyRate,
    r.StartDate,
    r.DueDate
FROM Rentals r
JOIN Customers c ON r.CustomerID = c.CustomerID
JOIN RentalItems ri ON r.RentalID = ri.RentalID
JOIN Equipment e ON ri.EquipmentID = e.EquipmentID
JOIN EquipmentCategories ec ON e.CategoryID = ec.CategoryID
WHERE r.RentalID = @RentalID;
GO