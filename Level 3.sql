USE Shop

SELECT OrderDate, TotalAmount
FROM Orders
WHERE CustomerID = 42;

DROP INDEX IX_Orders_CustomerId ON Orders

CREATE INDEX IX_Orders_CustomerId
ON Orders(CustomerID)
INCLUDE (OrderDate, TotalAmount)

SELECT OrderDate, TotalAmount
FROM Orders
WHERE CustomerID = 42;
