
USE SportShop;
GO

/* CREATE TRIGGER trg_ИмяТриггера
ON ИмяТаблицы          -- на какую таблицу вешаем (Sales, Products, Customers, Employees)
AFTER INSERT            -- или AFTER UPDATE / AFTER DELETE / INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;     -- чтобы SQL не спамил лишними сообщениями "(1 row affected)"

    -- 1. Если нужно проверить условие (например, дубль, лимит или запрещённый бренд):
    IF EXISTS (
        SELECT 1
        FROM INSERTED AS I   -- в INSERTED лежат новые строки (в DELETED — удалённые)
        WHERE ...            -- твоё условие
    )
    BEGIN
        PRINT N'Текст ошибки';
        ROLLBACK TRANSACTION; -- отменяем операцию
        RETURN;               -- выходим из триггера
    END

    -- 2. Если нужно записать данные в журнал (History, Archive, LastUnit) или обновить таблицу:
    INSERT INTO ЦелеваяТаблица (Колонка1, Колонка2)
    SELECT I.Поле1, I.Поле2
    FROM INSERTED AS I;
END;
GO
 */




-- №1 Під час продажу товару, заносити інформацію про продаж у таблицю "Історія". Таблиця "Історія" використовується для дубляжу інформації про всі продажі.

CREATE TRIGGER trg_InsertSaleHistory
ON Sales
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

INSERT INTO History (
    SaleId,
    ProductName,
    SalePrice,
    Quantity,
    SaleDate,
    EmployeeName,
    CustomerName
)
SELECT
    I.Id,
    P.Name,
    I.SalePrice,
    I.Quantity,
    I.SaleDate,
    E.LastName + ' ' + E.FirstName,
    C.LastName + ' ' + C.FirstName
FROM INSERTED AS I
JOIN Products AS P ON I.ProductId = P.Id
JOIN Employees AS E ON I.EmployeeId = E.Id
LEFT JOIN Customers AS C ON I.CustomerId = C.Id;

END;
GO


-- №2 Якщо після продажу товару не залишилося жодної одиниці цього товару, необхідно перенести інформацію про повністю проданий товар у таблицю "Архів".


CREATE TRIGGER trg_InsertSaleArchive
ON Sales
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;


    -- 1. Проверяем, хватает ли товара на складе (чтобы не уйти в минус)
    IF EXISTS (
        SELECT 1
        FROM INSERTED AS I
        JOIN Products AS P ON I.ProductId = P.Id
        WHERE P.StockQuantity < I.Quantity
    )
    BEGIN
        PRINT N'Недостатньо товару на складі!';
        ROLLBACK TRANSACTION;
        RETURN;
    END

    -- 2. Вычитаем проданное количество со склада
    UPDATE P
    SET P.StockQuantity = P.StockQuantity - I.Quantity
    FROM Products AS P
    JOIN INSERTED AS I ON P.Id = I.ProductId;

    -- 3. Если после продажи товара осталось 0 — заносим в LastUnit (или ProductArchive)
    INSERT INTO LastUnit (ProductId, ProductName, ManufacturerName)
    SELECT
        P.Id,
        P.Name,
        M.Name
    FROM INSERTED AS I
    JOIN Products AS P ON I.ProductId = P.Id
    JOIN Manufacturers AS M ON P.ManufacturerId = M.Id
    WHERE P.StockQuantity = 0;
END;
GO

-- №3 Не дозволяти реєструвати вже наявного клієнта. При вставці перевіряти наявність клієнта за ПІБ та email.


CREATE TRIGGER trg_PreventDuplicateCustomer
ON Customers
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
  IF EXISTS (
        SELECT 1
        FROM INSERTED AS I
        LEFT JOIN Customers AS C ON I.id <> C.Id
        WHERE C.FirstName = I.FirstName AND C.LastName = I.LastName AND C.Email = I.Email
    )
    BEGIN
        PRINT N'Клієнт з таким ПІБ та email вже існує!';
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- №4 Заборонити видалення співробітників, прийнятих на роботу до 2015 року.
CREATE TRIGGER trg_PreventDeleteOldEmployees
ON Employees
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM DELETED AS D
        WHERE YEAR(D.HireDate) < 2015
    )
    BEGIN
        PRINT N'Заборонено видаляти співробітників, прийнятих на роботу до 2015 року!';
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- №5 При новій покупці товару потрібно перевіряти загальну суму покупок клієнта.
-- Якщо сума перевищила 50000 грн, необхідно встановити відсоток знижки в 15%.
CREATE TRIGGER trg_UpdateCustomerDiscount
ON Sales
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE C
    SET C.DiscountPercent = 15
    FROM Customers AS C
    WHERE C.Id IN (SELECT DISTINCT CustomerId FROM INSERTED WHERE CustomerId IS NOT NULL)
      AND (
          SELECT SUM(S.SalePrice * S.Quantity)
          FROM Sales AS S
          WHERE S.CustomerId = C.Id
      ) > 50000;
END;
GO

-- №6 Заборонити додавати товар конкретної фірми. Наприклад, товар фірми "Спорт, сонце та штанга".
CREATE TRIGGER trg_PreventForbiddenManufacturer
ON Products
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM INSERTED AS I
        JOIN Manufacturers AS M ON I.ManufacturerId = M.Id
        WHERE M.Name = N'Спорт, сонце та штанга'
    )
    BEGIN
        PRINT N'Заборонено додавати товари виробника "Спорт, сонце та штанга"!';
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- №7 Під час продажу перевіряти кількість товару в наявності.
-- Якщо залишилася одна одиниця товару, необхідно внести інформацію про цей товар у таблицю "Остання Одиниця".
-- (Примітка: у №2 ми вже створили тригер на Sales, який зменшує StockQuantity;
-- щоб не було подвійного списання, перевіряємо поточний залишок у Products після продажу)
CREATE TRIGGER trg_CheckLastUnit
ON Sales
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO LastUnit (ProductId, ProductName, ManufacturerName)
    SELECT
        P.Id,
        P.Name,
        M.Name
    FROM INSERTED AS I
    JOIN Products AS P ON I.ProductId = P.Id
    JOIN Manufacturers AS M ON P.ManufacturerId = M.Id
    WHERE P.StockQuantity = 1;
END;
GO