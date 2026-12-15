USE EquipmentRentalDB;
GO

EXEC CreateRentalSafely
    @CustomerID = 12,
    @EquipmentID = 18,
    @StartDate = '2026-12-20',
    @DueDate = '2026-12-22';
GO