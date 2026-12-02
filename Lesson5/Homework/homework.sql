CREATE DATABASE SuperPuper_Academy;
GO

USE SuperPuper_Academy;
GO

-- 1. Базовые справочники (без внешних ключей)
CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Name CHECK (Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Surname CHECK (Surname <> '')
);

CREATE TABLE Subjects (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Subjects_Name CHECK (Name <> '')
        CONSTRAINT UQ_Subjects_Name UNIQUE
);

CREATE TABLE LectureRooms (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Building INT NOT NULL
        CONSTRAINT CK_LectureRooms_Building CHECK (Building BETWEEN 1 AND 5),
    Name NVARCHAR(10) NOT NULL
        CONSTRAINT CK_LectureRooms_Name CHECK (Name <> '')
        CONSTRAINT UQ_LectureRooms_Name UNIQUE
);

-- 2. Роли преподавателей (ссылаются на Teachers)
CREATE TABLE Assistants (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    TeacherId INT NOT NULL
        CONSTRAINT FK_Assistants_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE Curators (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    TeacherId INT NOT NULL
        CONSTRAINT FK_Curators_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE Deans (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    TeacherId INT NOT NULL
        CONSTRAINT FK_Deans_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE Heads (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    TeacherId INT NOT NULL
        CONSTRAINT FK_Heads_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

-- 3. Структура академии (ссылаются на Deans и Heads)
CREATE TABLE Faculties (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Building INT NOT NULL
        CONSTRAINT CK_Faculties_Building CHECK (Building BETWEEN 1 AND 5),
    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Faculties_Name CHECK (Name <> '')
        CONSTRAINT UQ_Faculties_Name UNIQUE,
    DeanId INT NOT NULL
        CONSTRAINT FK_Faculties_DeanId FOREIGN KEY REFERENCES Deans(Id)
);

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Building INT NOT NULL
        CONSTRAINT CK_Departments_Building CHECK (Building BETWEEN 1 AND 5),
    Name NVARCHAR(100) NOT NULL
        CONSTRAINT CK_Departments_Name CHECK (Name <> '')
        CONSTRAINT UQ_Departments_Name UNIQUE,
    FacultyId INT NOT NULL
        CONSTRAINT FK_Departments_FacultyId FOREIGN KEY REFERENCES Faculties(Id),
    HeadId INT NOT NULL
        CONSTRAINT FK_Departments_HeadId FOREIGN KEY REFERENCES Heads(Id)
);

CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(10) NOT NULL
        CONSTRAINT CK_Groups_Name CHECK (Name <> '')
        CONSTRAINT UQ_Groups_Name UNIQUE,
    Year INT NOT NULL
        CONSTRAINT CK_Groups_Year CHECK (Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Groups_DepartmentId FOREIGN KEY REFERENCES Departments(Id)
);

-- 4. Учебный процесс и связующие таблицы
CREATE TABLE Lectures (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    SubjectId INT NOT NULL
        CONSTRAINT FK_Lectures_SubjectId FOREIGN KEY REFERENCES Subjects(Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Lectures_TeacherId FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE GroupsCurators (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_GroupId FOREIGN KEY REFERENCES Groups(Id),
    CuratorId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_CuratorId FOREIGN KEY REFERENCES Curators(Id)
);

CREATE TABLE GroupsLectures (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_GroupId FOREIGN KEY REFERENCES Groups(Id),
    LectureId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_LectureId FOREIGN KEY REFERENCES Lectures(Id)
);

CREATE TABLE Schedules (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Class INT NOT NULL
        CONSTRAINT CK_Schedules_Class CHECK (Class BETWEEN 1 AND 8),
    DayOfWeek INT NOT NULL
        CONSTRAINT CK_Schedules_DayOfWeek CHECK (DayOfWeek BETWEEN 1 AND 7),
    Week INT NOT NULL
        CONSTRAINT CK_Schedules_Week CHECK (Week BETWEEN 1 AND 52),
    LectureId INT NOT NULL
        CONSTRAINT FK_Schedules_LectureId FOREIGN KEY REFERENCES Lectures(Id),
    LectureRoomId INT NOT NULL
        CONSTRAINT FK_Schedules_LectureRoomId FOREIGN KEY REFERENCES LectureRooms(Id)
);
