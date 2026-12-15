USE EquipmentRentalDB_Restored;
GO

SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount FROM Customers
UNION ALL
SELECT 'EquipmentCategories', COUNT(*) FROM EquipmentCategories
UNION ALL
SELECT 'Equipment', COUNT(*) FROM Equipment
UNION ALL
SELECT 'Rentals', COUNT(*) FROM Rentals
UNION ALL
SELECT 'RentalItems', COUNT(*) FROM RentalItems;
GO