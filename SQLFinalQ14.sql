-- Routine 14: Customer Rental History Procedure

USE EquipmentRentalDB;
GO

CREATE OR ALTER PROCEDURE GetCustomerRentalHistory
    @CustomerID INT
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Customers
        WHERE CustomerID = @CustomerID
    )
    BEGIN
        SELECT 'Customer does not exist.' AS Message;
        RETURN;
    END;

    SELECT
        c.CustomerID,
        c.FirstName,
        c.LastName,
        r.RentalID,
        r.StartDate,
        r.DueDate,
        r.ReturnDate,
        e.EquipmentName,
        ri.AgreedDailyRate
    FROM Customers c
    LEFT JOIN Rentals r
        ON c.CustomerID = r.CustomerID
    LEFT JOIN RentalItems ri
        ON r.RentalID = ri.RentalID
    LEFT JOIN Equipment e
        ON ri.EquipmentID = e.EquipmentID
    WHERE c.CustomerID = @CustomerID
    ORDER BY r.RentalID;
END;
GO

-- Test with an existing customer
EXEC GetCustomerRentalHistory @CustomerID = 1;
GO

-- Test with a nonexistent customer
EXEC GetCustomerRentalHistory @CustomerID = 999;
GO