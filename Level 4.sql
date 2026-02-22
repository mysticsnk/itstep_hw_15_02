USE Shop

DROP INDEX IX_Orders_OrderDate_Status ON Orders

CREATE INDEX IX_Orders_OrderDate_Status
ON Orders(OrderDate, Status)

SELECT * FROM Orders WHERE OrderDate = '2023-10-15' AND Status = 'New'