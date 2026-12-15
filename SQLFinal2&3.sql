USE EquipmentRentalDB;
GO

SELECT
    e.EquipmentName,
    c.CategoryName,
    e.DailyRate
FROM Equipment e
JOIN EquipmentCategories c
    ON e.CategoryID = c.CategoryID
WHERE NOT EXISTS (
    SELECT 1
    FROM RentalItems ri
    WHERE ri.EquipmentID = e.EquipmentID
)
ORDER BY e.EquipmentName;
GO