-- Hanya jalan di SQL Server 2016+
SELECT p.Name, tags.value
FROM Production.Product AS p
CROSS APPLY STRING_SPLIT(p.Color, ',') AS tags
WHERE p.Color IS NOT NULL;