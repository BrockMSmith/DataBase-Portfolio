USE EquipmentRentalDB;
GO

SELECT
    COUNT(DISTINCT CustomerID) AS CustomersWithPhones,
    (SELECT COUNT(*) FROM SyntheticCustomers) AS TotalCustomers,
    CAST(
        COUNT(DISTINCT CustomerID) * 100.0 /
        (SELECT COUNT(*) FROM SyntheticCustomers)
        AS DECIMAL(5,2)
    ) AS PhoneCoveragePercentage
FROM SyntheticCustomerPhones;

SELECT COUNT(*) AS TotalPhoneNumbers
FROM SyntheticCustomerPhones;

SELECT CustomerID, COUNT(*) AS PhoneCount
FROM SyntheticCustomerPhones
GROUP BY CustomerID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS DuplicatePhoneNumbers
FROM (
    SELECT PhoneNumber
    FROM SyntheticCustomerPhones
    GROUP BY PhoneNumber
    HAVING COUNT(*) > 1
) AS Duplicates;
GO