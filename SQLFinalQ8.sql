-- Routine 08: Increase Current Rates by 8%

USE EquipmentRentalDB;
GO

SELECT
    e.EquipmentName,
    e.DailyRate AS BeforeRate
FROM Equipment e
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Power Tools';

UPDATE e
SET DailyRate = DailyRate * 1.08
FROM Equipment e
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Power Tools';

SELECT
    e.EquipmentName,
    e.DailyRate AS UpdatedRate
FROM Equipment e
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Power Tools';

SELECT
    e.EquipmentName,
    ri.AgreedDailyRate AS PreviousRentalRate
FROM RentalItems ri
JOIN Equipment e
    ON ri.EquipmentID = e.EquipmentID
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Power Tools';
GO