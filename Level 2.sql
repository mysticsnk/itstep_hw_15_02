USE Shop

SELECT * FROM Orders WHERE CustomerID = 42
-- Old:
-- [2026-02-22 19:15:30] [S0000][3615] Table 'Orders'. Scan count 1, logical reads 492 жееесть фу фу фу

CREATE NONCLUSTERED INDEX IX_Orders_CustomerId ON Orders(CustomerId)

SELECT * FROM Orders WHERE CustomerID = 42
-- New:
-- [2026-02-22 19:17:26] [S0000][3615] Table 'Orders'. Scan count 1, logical reads 68 оооо темка