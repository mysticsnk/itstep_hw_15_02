USE Shop
-- 1. Створення таблиці
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY, -- Автоматично створить Clustered Index
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    ShippingAddress NVARCHAR(255) DEFAULT 'Some standard address str., 123'
);
GO

-- 2. Генерація 50,000 рядків тестових даних
SET NOCOUNT ON;
DECLARE @i INT = 0;

WHILE @i < 50000
BEGIN
    INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status)
    VALUES (
        FLOOR(RAND() * 1000) + 1, -- 1000 різних клієнтів
        DATEADD(DAY, -FLOOR(RAND() * 365), GETDATE()), -- Випадкова дата за останній рік
        CAST(RAND() * 5000 AS DECIMAL(10,2)), -- Сума від 0 до 5000
        CASE FLOOR(RAND() * 4)
            WHEN 0 THEN 'New'
            WHEN 1 THEN 'Processing'
            WHEN 2 THEN 'Shipped'
            WHEN 3 THEN 'Delivered'
        END
    );
    SET @i = @i + 1;
END
SET NOCOUNT OFF;
PRINT 'Дані успішно згенеровано!';
GO