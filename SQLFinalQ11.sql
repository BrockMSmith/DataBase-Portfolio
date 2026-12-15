-- Routine 11: Display Active User Sessions

USE EquipmentRentalDB;
GO

SELECT
    s.session_id AS SessionID,
    s.login_name AS LoginName,
    s.database_id AS DatabaseID,
    DB_NAME(s.database_id) AS DatabaseName,
    s.login_time AS ConnectionTime
FROM sys.dm_exec_sessions s
WHERE s.is_user_process = 1
ORDER BY s.session_id;
GO