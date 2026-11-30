CREATE DATABASE FullAcademy2;
GO

USE FullAcademy2;
GO

CREATE TABLE Curators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Curators2 PRIMARY KEY,

    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Name2 CHECK (Name <> ''),

    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Surname2 CHECK (Surname <> '')
);

CREATE TABLE Faculties (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Faculties2 PRIMARY KEY,

    Financing MONEY NOT NULL
        CONSTRAINT CK_Faculties_Financing2 CHECK (Financing >= 0)
        CONSTRAINT DF_Faculties_Financing2 DEFAULT (0),

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Faculties_Name2 CHECK (Name <> '')
        CONSTRAINT UQ_Faculties_Name2 UNIQUE
);

CREATE TABLE Subjects (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Subjects2 PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Subjects_Name2 CHECK (Name <> '')
        CONSTRAINT UQ_Subjects_Name2 UNIQUE
);

CREATE TABLE Teachers (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Teachers2 PRIMARY KEY,

    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Name2 CHECK (Name <> ''),

    Salary MONEY NOT NULL
        CONSTRAINT CK_Teachers_Salary2 CHECK (Salary > 0),

    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Surname2 CHECK (Surname <> '')
);

CREATE TABLE Departments (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Departments2 PRIMARY KEY,

    Financing MONEY NOT NULL
        CONSTRAINT CK_Departments_Financing2 CHECK (Financing >= 0)
        CONSTRAINT DF_Departments_Financing2 DEFAULT (0),

    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Departments_Name2 CHECK (Name <> '')
        CONSTRAINT UQ_Departments_Name2 UNIQUE,

    FacultyId INT NOT NULL
        CONSTRAINT FK_Departments_FacultyId2 FOREIGN KEY REFERENCES Faculties(Id)
);

CREATE TABLE Lectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Lectures2 PRIMARY KEY,

    LectureRoom NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Lectures_LectureRoom2 CHECK (LectureRoom <> ''),

    SubjectId INT NOT NULL
        CONSTRAINT FK_Lectures_SubjectId2 FOREIGN KEY REFERENCES Subjects(Id),

    TeacherId INT NOT NULL
        CONSTRAINT FK_Lectures_TeacherId2 FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE Groups (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Groups2 PRIMARY KEY,

    Name NVARCHAR(10) NOT NULL
        CONSTRAINT CK_Groups_Name2 CHECK (Name <> '')
        CONSTRAINT UQ_Groups_Name2 UNIQUE,

    Year INT NOT NULL
        CONSTRAINT CK_Groups_Year2 CHECK (Year BETWEEN 1 AND 5),

    DepartmentId INT NOT NULL
        CONSTRAINT FK_Groups_DepartmentId2 FOREIGN KEY REFERENCES Departments(Id)
);

CREATE TABLE GroupsCurators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsCurators2 PRIMARY KEY,

    CuratorId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_CuratorId2 FOREIGN KEY REFERENCES Curators(Id),

    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_GroupId2 FOREIGN KEY REFERENCES Groups(Id)
);

CREATE TABLE GroupsLectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsLectures2 PRIMARY KEY,

    DayOfWeek INT NOT NULL
        CONSTRAINT CK_GroupsLectures_DayOfWeek2 CHECK (DayOfWeek BETWEEN 1 AND 7),

    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_GroupId2 FOREIGN KEY REFERENCES Groups(Id),

    LectureId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_LectureId2 FOREIGN KEY REFERENCES Lectures(Id)
);
