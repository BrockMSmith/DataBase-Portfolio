
-- Test 1: Reject a due date before the start date
INSERT INTO Rentals (CustomerID, StartDate, DueDate, ReturnDate)
VALUES (1, '2026-07-10', '2026-07-05', NULL);

-- Test 2: Reject a nonpositive equipment rate
INSERT INTO Equipment (EquipmentName, CategoryID, DailyRate)
VALUES ('Invalid Equipment', 1, -50.00);
GO
