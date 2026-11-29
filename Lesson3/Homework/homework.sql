CREATE DATABASE FullAcademy;
GO

USE FullAcademy;
GO

-- 1. Куратори (Curators)
CREATE TABLE Curators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Curators PRIMARY KEY,

    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Name CHECK (Name <> ''),

    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Surname CHECK (Surname <> '')
);

-- 3. Факультети (Faculties)
CREATE TABLE Faculties (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Faculties PRIMARY KEY,

    Financing MONEY NOT NULL
        CONSTRAINT CK_Faculties_Financing CHECK (Financing >= 0)
        CONSTRAINT DF_Faculties_Financing DEFAULT (0),

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Faculties_Name CHECK (Name <> '')
        CONSTRAINT UQ_Faculties_Name UNIQUE
);

-- 8. Дисципліни (Subjects)
CREATE TABLE Subjects (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Subjects PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Subjects_Name CHECK (Name <> '')
        CONSTRAINT UQ_Subjects_Name UNIQUE
);

-- 9. Викладачі (Teachers)
CREATE TABLE Teachers (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Teachers PRIMARY KEY,

    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Name CHECK (Name <> ''),

    Salary MONEY NOT NULL
        CONSTRAINT CK_Teachers_Salary CHECK (Salary > 0),

    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Surname CHECK (Surname <> '')
);

-- 2. Кафедри (Departments)
CREATE TABLE Departments (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Departments PRIMARY KEY,

    Financing MONEY NOT NULL
        CONSTRAINT CK_Departments_Financing CHECK (Financing >= 0)
        CONSTRAINT DF_Departments_Financing DEFAULT (0),

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Departments_Name CHECK (Name <> '')
        CONSTRAINT UQ_Departments_Name UNIQUE,

    FacultyId INT NOT NULL
        CONSTRAINT FK_Departments_FacultyId FOREIGN KEY REFERENCES Faculties(Id)
);

-- 7. Лекції (Lectures)
CREATE TABLE Lectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Lectures PRIMARY KEY,

    LectureRoom NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Lectures_LectureRoom CHECK (LectureRoom <> ''),

    SubjectId INT NOT NULL
        CONSTRAINT FK_Lectures_SubjectId FOREIGN KEY REFERENCES Subjects(Id),

    TeacherId INT NOT NULL
        CONSTRAINT FK_Lectures_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

-- 4. Групи (Groups)
CREATE TABLE Groups (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Groups PRIMARY KEY,

    Name NVARCHAR(10) NOT NULL
        CONSTRAINT CK_Groups_Name CHECK (Name <> '')
        CONSTRAINT UQ_Groups_Name UNIQUE,

    Year INT NOT NULL
        CONSTRAINT CK_Groups_Year CHECK (Year BETWEEN 1 AND 5),

    DepartmentId INT NOT NULL
        CONSTRAINT FK_Groups_DepartmentId FOREIGN KEY REFERENCES Departments(Id)
);

-- 5. Групи та куратори (GroupsCurators)
CREATE TABLE GroupsCurators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsCurators PRIMARY KEY,

    CuratorId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_CuratorId FOREIGN KEY REFERENCES Curators(Id),

    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_GroupId FOREIGN KEY REFERENCES Groups(Id)
);

-- 6. Групи та лекції (GroupsLectures)
CREATE TABLE GroupsLectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsLectures PRIMARY KEY,

    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_GroupId FOREIGN KEY REFERENCES Groups(Id),

    LectureId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_LectureId FOREIGN KEY REFERENCES Lectures(Id)
);
