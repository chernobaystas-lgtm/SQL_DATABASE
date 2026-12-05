USE SportShop;
GO

-- =========================================================================
-- 1. Вывести все товары (с брендом, категорией, цветом), работников и покупателей
-- =========================================================================
SELECT
    P.Id,
    P.Name AS ProductName,
    C.Name AS Category,
    M.Name AS Manufacturer,
    Col.Name AS Color,
    P.CostPrice,
    P.SalePrice,
    P.StockQuantity,
    P.ShelfQuantity
FROM Products AS P
JOIN Categories AS C ON P.CategoryId = C.Id
JOIN Manufacturers AS M ON P.ManufacturerId = M.Id
JOIN Colors AS Col ON P.ColorId = Col.Id;

SELECT
    E.Id,
    E.LastName + ' ' + E.FirstName + ISNULL(' ' + E.MiddleName, '') AS FullName,
    Pos.Name AS Position,
    E.BirthDate,
    E.HireDate,
    E.Salary,
    E.Bonus,
    E.Phone,
    E.Email
FROM Employees AS E
JOIN Positions AS Pos ON E.PositionId = Pos.Id;

SELECT * FROM Customers;


-- =========================================================================
-- 2. Самый старый и самый молодой работник (3 разных метода)
-- =========================================================================

-- Метод А (Стандартный через UNION ALL + TOP 1): быстро и понятно
SELECT 'Найстарший' AS Status, LastName, FirstName, BirthDate
FROM (SELECT TOP WITH TIES 1 LastName, FirstName, BirthDate FROM Employees ORDER BY BirthDate ASC) AS Oldest
UNION ALL
SELECT 'Наймолодший' AS Status, LastName, FirstName, BirthDate
FROM (SELECT TOP WITH TIES 1 LastName, FirstName, BirthDate FROM Employees ORDER BY BirthDate DESC) AS Youngest;

-- Метод Б (Через подзапрос с MIN и MAX): если родились в один день — выведет обоих
SELECT
    CASE WHEN BirthDate = (SELECT MIN(BirthDate) FROM Employees) THEN N'Найстарший' ELSE N'Наймолодший' END AS Status,
    LastName, FirstName, BirthDate
FROM Employees
WHERE BirthDate = (SELECT MIN(BirthDate) FROM Employees)
   OR BirthDate = (SELECT MAX(BirthDate) FROM Employees);

-- Метод В (Странный/хитрый через ALL из 5-го урока): без MIN/MAX и без TOP
SELECT N'Найстарший' AS Status, LastName, FirstName, BirthDate
FROM Employees
WHERE BirthDate <= ALL (SELECT BirthDate FROM Employees)
UNION ALL
SELECT N'Наймолодший' AS Status, LastName, FirstName, BirthDate
FROM Employees
WHERE BirthDate >= ALL (SELECT BirthDate FROM Employees);


-- =========================================================================
-- 3. Покупатель, который принёс самую большую прибыль (выручку)
-- =========================================================================

-- Метод А (Обычный через TOP 1 WITH TIES — если у двоих одинаковый рекорд, покажет обоих)
SELECT TOP 1 WITH TIES
    C.Id,
    C.LastName,
    C.FirstName,
    SUM(S.SalePrice * S.Quantity) AS TotalSpent
FROM Customers AS C
JOIN Sales AS S ON C.Id = S.CustomerId
GROUP BY C.Id, C.LastName, C.FirstName
ORDER BY TotalSpent DESC;

-- Метод Б (Продвинутый через CTE и оконную функцию DENSE_RANK)
WITH CustomerProfit AS (
    SELECT
        C.Id,
        C.LastName,
        C.FirstName,
        SUM(S.SalePrice * S.Quantity) AS TotalSpent,
        DENSE_RANK() OVER (ORDER BY SUM(S.SalePrice * S.Quantity) DESC) AS RankPlace
    FROM Customers AS C
    JOIN Sales AS S ON C.Id = S.CustomerId
    GROUP BY C.Id, C.LastName, C.FirstName
)
SELECT Id, LastName, FirstName, TotalSpent
FROM CustomerProfit
WHERE RankPlace = 1;


-- =========================================================================
-- 4. Топ-5 самых малочисленных товаров и Топ-5 самых многочисленных (по сумме склад + полка)
-- =========================================================================

-- Топ-5 меньше всего (обычный метод через TOP 5)
SELECT TOP 5
    Name,
    StockQuantity,
    ShelfQuantity,
    (StockQuantity + ShelfQuantity) AS TotalQty
FROM Products
ORDER BY TotalQty ASC;

-- Топ-5 больше всего (через оконную функцию ROW_NUMBER — так делают в аналитике)
WITH RankedProducts AS (
    SELECT
        Name,
        (StockQuantity + ShelfQuantity) AS TotalQty,
        ROW_NUMBER() OVER (ORDER BY (StockQuantity + ShelfQuantity) DESC) AS RowNum
    FROM Products
)
SELECT Name, TotalQty
FROM RankedProducts
WHERE RowNum <= 5;


-- =========================================================================
-- 5. Самый большой налог в бухгалтерии (2 метода)
-- =========================================================================

-- Метод А (Через подзапрос с MAX)
SELECT *
FROM Accounting
WHERE Taxes = (SELECT MAX(Taxes) FROM Accounting);

-- Метод Б (Хитрый через ALL — без агрегатных функций)
SELECT *
FROM Accounting
WHERE Taxes >= ALL (SELECT Taxes FROM Accounting);


-- =========================================================================
-- 6. Самый выгодный товар:
--    Вариант 1 — который чаще всего берут (по количеству проданных штук)
--    Вариант 2 — который принёс больше всего чистой прибыли (маржи)
-- =========================================================================

-- Вариант 1: Чаще всего берут (по штукам)
SELECT TOP 1 WITH TIES
    P.Name,
    SUM(S.Quantity) AS TotalUnitsSold
FROM Products AS P
JOIN Sales AS S ON P.Id = S.ProductId
GROUP BY P.Id, P.Name
ORDER BY TotalUnitsSold DESC;

-- Вариант 2: Самый прибыльный по деньгам (Цена продажи минус Себестоимость)
SELECT TOP 1 WITH TIES
    P.Name,
    SUM((S.SalePrice - P.CostPrice) * S.Quantity) AS NetProfit
FROM Products AS P
JOIN Sales AS S ON P.Id = S.ProductId
GROUP BY P.Id, P.Name
ORDER BY NetProfit DESC;


-- =========================================================================
-- 7. Любой покупатель (например, Id = 1) и вся его корзина покупок
-- =========================================================================
SELECT
    C.LastName + ' ' + C.FirstName AS Customer,
    P.Name AS Product,
    S.SalePrice,
    S.Quantity,
    (S.SalePrice * S.Quantity) AS LineTotal,
    S.SaleDate
FROM Customers AS C
JOIN Sales AS S ON C.Id = S.CustomerId
JOIN Products AS P ON S.ProductId = P.Id
WHERE C.Id = 1;


-- =========================================================================
-- 8. Из корзины этого покупателя (Id = 1): самый дорогой товар и товар, которого он взял меньше всего
-- (Используем CTE, чтобы не дублировать запрос корзины дважды)
-- =========================================================================
WITH CustomerCart AS (
    SELECT
        P.Name AS ProductName,
        S.SalePrice,
        S.Quantity
    FROM Sales AS S
    JOIN Products AS P ON S.ProductId = P.Id
    WHERE S.CustomerId = 1
)
SELECT N'Найдорожчий товар у кошику' AS Criteria, ProductName, SalePrice, Quantity
FROM CustomerCart
WHERE SalePrice = (SELECT MAX(SalePrice) FROM CustomerCart)
UNION ALL
SELECT N'Взяв найменше (за кількістю)' AS Criteria, ProductName, SalePrice, Quantity
FROM CustomerCart
WHERE Quantity = (SELECT MIN(Quantity) FROM CustomerCart);
