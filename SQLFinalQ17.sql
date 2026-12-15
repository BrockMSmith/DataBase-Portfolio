USE EquipmentRentalDB;
GO

EXECUTE AS USER = 'ReportReader';

SELECT TOP 10 *
FROM vw_EquipmentRentalReport;

BEGIN TRY
    UPDATE Customers
    SET City = City
    WHERE CustomerID = 1;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ExpectedPermissionError;
END CATCH;

REVERT;
GO