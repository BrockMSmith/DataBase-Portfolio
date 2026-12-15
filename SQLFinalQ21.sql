USE EquipmentRentalDB;
GO

SELECT
    e.EquipmentID,
    e.EquipmentName,
    m.MaintenanceDate,
    m.Description,
    m.MaintenanceCost
FROM EquipmentRentalDB.dbo.Equipment e
JOIN EquipmentMaintenanceDB.dbo.MaintenanceRecords m
    ON e.EquipmentID = m.EquipmentID
ORDER BY e.EquipmentID;
GO