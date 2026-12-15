-- Routine 04: Equipment Category Summary

USE EquipmentRentalDB;
GO

SELECT
    c.CategoryName,
    COUNT(e.EquipmentID) AS EquipmentCount,
    AVG(e.DailyRate) AS AverageDailyRate
FROM EquipmentCategories c
LEFT JOIN Equipment e
    ON c.CategoryID = e.CategoryID
GROUP BY c.CategoryName
ORDER BY AverageDailyRate DESC;
GO