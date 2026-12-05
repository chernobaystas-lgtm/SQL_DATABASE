IF DB_ID(N'SportShop') IS NULL
    CREATE DATABASE SportShop;
GO

USE SportShop;
GO

-- 1. Справочники для товаров (Бренды, Категории, Цвета)
CREATE TABLE Manufacturers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Colors (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(50) NOT NULL UNIQUE
);

-- 2. Справочник должностей и Сотрудники
CREATE TABLE Positions (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    MiddleName NVARCHAR(50) NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(30) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    HireDate DATE NOT NULL,
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Bonus MONEY NOT NULL DEFAULT 0 CHECK (Bonus >= 0),
    PositionId INT NOT NULL FOREIGN KEY REFERENCES Positions(Id)
);

-- 3. Покупатели
CREATE TABLE Customers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    MiddleName NVARCHAR(50) NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(30) NOT NULL UNIQUE,
    Gender NVARCHAR(10) NOT NULL CHECK (Gender IN (N'Чоловіча', N'Жіноча')),
    DiscountPercent INT NOT NULL DEFAULT 0 CHECK (DiscountPercent BETWEEN 0 AND 100),
    IsSubscribed BIT NOT NULL DEFAULT 0
);

-- 4. Товары, Склад и Полка
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(150) NOT NULL,
    CategoryId INT NOT NULL FOREIGN KEY REFERENCES Categories(Id),
    ManufacturerId INT NOT NULL FOREIGN KEY REFERENCES Manufacturers(Id),
    ColorId INT NOT NULL FOREIGN KEY REFERENCES Colors(Id),
    CostPrice MONEY NOT NULL CHECK (CostPrice > 0),
    SalePrice MONEY NOT NULL CHECK (SalePrice > 0),
    StockQuantity INT NOT NULL DEFAULT 0 CHECK (StockQuantity >= 0),
    ShelfQuantity INT NOT NULL DEFAULT 0 CHECK (ShelfQuantity >= 0)
);

CREATE TABLE Warehouse (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Address NVARCHAR(200) NOT NULL,
    MonthlyRent MONEY NOT NULL DEFAULT 0 CHECK (MonthlyRent >= 0),
    ManagerId INT NOT NULL FOREIGN KEY REFERENCES Employees(Id)
);

CREATE TABLE Shelf (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ProductId INT NOT NULL FOREIGN KEY REFERENCES Products(Id),
    ShelfNumber NVARCHAR(20) NOT NULL,
    DisplayQuantity INT NOT NULL DEFAULT 0 CHECK (DisplayQuantity >= 0)
);

-- 5. Продажи (корзина покупок) и Бухгалтерия
CREATE TABLE Sales (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ProductId INT NOT NULL FOREIGN KEY REFERENCES Products(Id),
    SalePrice MONEY NOT NULL CHECK (SalePrice > 0),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    SaleDate DATETIME NOT NULL DEFAULT GETDATE(),
    EmployeeId INT NOT NULL FOREIGN KEY REFERENCES Employees(Id),
    CustomerId INT NULL FOREIGN KEY REFERENCES Customers(Id)
);

CREATE TABLE Accounting (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    RecordDate DATE NOT NULL DEFAULT GETDATE(),
    Income MONEY NOT NULL DEFAULT 0,
    Taxes MONEY NOT NULL DEFAULT 0,
    Expenses MONEY NOT NULL DEFAULT 0
);

-- 6. Служебные таблицы под триггеры из Задания 2 (Історія, Архів, Остання Одиниця)
CREATE TABLE History (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    SaleId INT NOT NULL,
    ProductName NVARCHAR(150) NOT NULL,
    SalePrice MONEY NOT NULL,
    Quantity INT NOT NULL,
    SaleDate DATETIME NOT NULL,
    EmployeeName NVARCHAR(150) NOT NULL,
    CustomerName NVARCHAR(150) NULL
);

CREATE TABLE Archive (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    EmployeeId INT NOT NULL,
    FullName NVARCHAR(150) NOT NULL,
    PositionName NVARCHAR(100) NOT NULL,
    HireDate DATE NOT NULL,
    Salary MONEY NOT NULL,
    FiredDate DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE LastUnit (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ProductId INT NOT NULL,
    ProductName NVARCHAR(150) NOT NULL,
    ManufacturerName NVARCHAR(100) NOT NULL,
    SoldOutDate DATETIME NOT NULL DEFAULT GETDATE()
);
