-- Routine 13: Equipment Audit Trigger

USE EquipmentRentalDB;
GO

CREATE TABLE EquipmentAudit (
    AuditID INT PRIMARY KEY IDENTITY(1,1),
    OperationType VARCHAR(10),
    EquipmentID INT,
    OldEquipmentName VARCHAR(100),
    NewEquipmentName VARCHAR(100),
    OldDailyRate DECIMAL(10,2),
    NewDailyRate DECIMAL(10,2),
    AuditDate DATETIME DEFAULT GETDATE(),
    LoginName VARCHAR(100)
);
GO

CREATE OR ALTER TRIGGER trg_EquipmentAudit
ON Equipment
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    INSERT INTO EquipmentAudit (
        OperationType,
        EquipmentID,
        OldEquipmentName,
        NewEquipmentName,
        OldDailyRate,
        NewDailyRate,
        LoginName
    )
    SELECT
        CASE
            WHEN d.EquipmentID IS NULL THEN 'INSERT'
            WHEN i.EquipmentID IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        COALESCE(i.EquipmentID, d.EquipmentID),
        d.EquipmentName,
        i.EquipmentName,
        d.DailyRate,
        i.DailyRate,
        SUSER_SNAME()
    FROM inserted i
    FULL OUTER JOIN deleted d
        ON i.EquipmentID = d.EquipmentID;
END;
GO

-- Test multiple inserts
INSERT INTO Equipment (EquipmentName, CategoryID, DailyRate)
VALUES
('Audit Test Item 1', 1, 50.00),
('Audit Test Item 2', 1, 75.00);
GO

-- Test multiple updates
UPDATE Equipment
SET DailyRate = DailyRate + 10
WHERE EquipmentName IN ('Audit Test Item 1', 'Audit Test Item 2');
GO

-- Test multiple deletes
DELETE FROM Equipment
WHERE EquipmentName IN ('Audit Test Item 1', 'Audit Test Item 2');
GO

-- Display audit records
SELECT *
FROM EquipmentAudit
ORDER BY AuditID;
GO