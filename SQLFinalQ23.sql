USE EquipmentRentalDB;
GO

SELECT COUNT(*) AS TotalCustomers
FROM SyntheticCustomers;

SELECT COUNT(DISTINCT FirstName + ' ' + LastName) AS UniqueFullNames
FROM SyntheticCustomers;

SELECT LastName, COUNT(*) AS SurnameCount
FROM SyntheticCustomers
GROUP BY LastName
HAVING COUNT(*) BETWEEN 100 AND 249
ORDER BY LastName;
GO