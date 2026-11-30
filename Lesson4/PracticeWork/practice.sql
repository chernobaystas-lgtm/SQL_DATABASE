USE master;
GO

CREATE DATABASE FullHospital2;
GO

USE FullHospital2;
GO


-- 1. Відділення (Departments)
CREATE TABLE Departments (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Departments1 PRIMARY KEY,

    Building INT NOT NULL
        CONSTRAINT CK_Departments_Building1 CHECK (Building >= 1)
        CONSTRAINT DF_Departments_Building1 DEFAULT (1),

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Departments_Name1 CHECK (Name <> '')
        CONSTRAINT UQ_Departments_Name1 UNIQUE
);

-- 2. Лікарі (Doctors)
CREATE TABLE Doctors (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Doctors1 PRIMARY KEY,

    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Doctors_Name1 CHECK (Name <> ''),

    Premium MONEY NOT NULL
        CONSTRAINT CK_Doctors_Premium1 CHECK (Premium >= 0)
        CONSTRAINT DF_Doctors_Premium1 DEFAULT (0),

    Salary MONEY NOT NULL
        CONSTRAINT CK_Doctors_Salary1 CHECK (Salary > 0),

    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Doctors_Surname1 CHECK (Surname <> '')
);

-- 3. Спеціалізації (Specializations)
CREATE TABLE Specializations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Specializations1 PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Specializations_Name1 CHECK (Name <> '')
        CONSTRAINT UQ_Specializations_Name1 UNIQUE
);

-- 4. Спонсори (Sponsors)
CREATE TABLE Sponsors (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Sponsors1 PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Sponsors_Name1 CHECK (Name <> '')
        CONSTRAINT UQ_Sponsors_Name1 UNIQUE
);

-- 5. Обстеження (Examinations)
CREATE TABLE Examinations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Examinations1 PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Examinations_Name1 CHECK (Name <> '')
        CONSTRAINT UQ_Examinations_Name1 UNIQUE
);

-- 6. Лікарі та спеціалізації (DoctorsSpecializations)
CREATE TABLE DoctorsSpecializations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_DoctorsSpecializations1 PRIMARY KEY,

    DoctorId INT NOT NULL
        CONSTRAINT FK_DoctorsSpecializations_DoctorId1 FOREIGN KEY REFERENCES Doctors(Id),

    SpecializationId INT NOT NULL
        CONSTRAINT FK_DoctorsSpecializations_SpecializationId1 FOREIGN KEY REFERENCES Specializations(Id)
);

-- 7. Пожертвування (Donations)
CREATE TABLE Donations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Donations1 PRIMARY KEY,

    Amount MONEY NOT NULL
        CONSTRAINT CK_Donations_Amount1 CHECK (Amount > 0),

    [Date] DATE NOT NULL
        CONSTRAINT CK_Donations_Date1 CHECK ([Date] <= GETDATE())
        CONSTRAINT DF_Donations_Date1 DEFAULT (GETDATE()),

    DepartmentId INT NOT NULL
        CONSTRAINT FK_Donations_DepartmentId1 FOREIGN KEY REFERENCES Departments(Id),

    SponsorId INT NOT NULL
        CONSTRAINT FK_Donations_SponsorId1 FOREIGN KEY REFERENCES Sponsors(Id)
);

-- 8. Відпустки (Vacations)
CREATE TABLE Vacations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Vacations1 PRIMARY KEY,

    EndDate DATE NOT NULL,

    StartDate DATE NOT NULL,

    DoctorId INT NOT NULL
        CONSTRAINT FK_Vacations_DoctorId1 FOREIGN KEY REFERENCES Doctors(Id),

    CONSTRAINT CK_Vacations_EndDate1 CHECK (EndDate > StartDate)
);

-- 9. Палати (Wards)
CREATE TABLE Wards (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Wards1 PRIMARY KEY,

    Name NVARCHAR(20) NOT NULL
        CONSTRAINT CK_Wards_Name1 CHECK (Name <> '')
        CONSTRAINT UQ_Wards_Name1 UNIQUE,

    Places INT NOT NULL
        CONSTRAINT CK_Wards_Places1 CHECK (Places >= 1),

    DepartmentId INT NOT NULL
        CONSTRAINT FK_Wards_DepartmentId1 FOREIGN KEY REFERENCES Departments(Id)
);

-- 10. Лікарі та обстеження (DoctorsExaminations)
CREATE TABLE DoctorsExaminations (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_DoctorsExaminations1 PRIMARY KEY,

    EndTime TIME NOT NULL,

    StartTime TIME NOT NULL
        CONSTRAINT CK_DoctorsExaminations_StartTime1 CHECK (StartTime BETWEEN '08:00' AND '18:00'),

    DoctorId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_DoctorId1 FOREIGN KEY REFERENCES Doctors(Id),

    ExaminationId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_ExaminationId1 FOREIGN KEY REFERENCES Examinations(Id),

    WardId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_WardId1 FOREIGN KEY REFERENCES Wards(Id),

    CONSTRAINT CK_DoctorsExaminations_EndTime1 CHECK (EndTime > StartTime)
);
