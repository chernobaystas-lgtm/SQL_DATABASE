IF DB_ID(N'University_5') IS NULL
    CREATE DATABASE University_5;
GO

USE University_5;
GO

IF OBJECT_ID(N'Departments', N'U') IS NULL
CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL
);

IF OBJECT_ID(N'Subjects', N'U') IS NULL
CREATE TABLE Subjects (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL
);

IF OBJECT_ID(N'Groups', N'U') IS NULL
CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY,
    GroupName NVARCHAR(50),
    FacultyId INT
);

IF OBJECT_ID(N'Teachers', N'U') IS NULL
CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY,
    LastName NVARCHAR(50),
    FirstName NVARCHAR(50),
    BirthDate DATE,
    DepartmentId INT NULL,
    FOREIGN KEY (DepartmentId) REFERENCES Departments(Id)
);

IF OBJECT_ID(N'Students', N'U') IS NULL
CREATE TABLE Students (
    Id INT PRIMARY KEY IDENTITY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    BirthDate DATE,
    Grants INT NULL,
    Email NVARCHAR(100),
    GroupId INT NULL,
    FOREIGN KEY (GroupId) REFERENCES Groups(Id)
);

IF OBJECT_ID(N'TeachersSubjects', N'U') IS NULL
CREATE TABLE TeachersSubjects (
    TeacherId INT,
    SubjectId INT,
    PRIMARY KEY (TeacherId, SubjectId),
    FOREIGN KEY (TeacherId) REFERENCES Teachers(Id),
    FOREIGN KEY (SubjectId) REFERENCES Subjects(Id)
);

IF OBJECT_ID(N'Achievements', N'U') IS NULL
CREATE TABLE Achievements (
    Id INT PRIMARY KEY IDENTITY,
    StudentId INT,
    SubjectId INT,
    Assesment INT,
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (SubjectId) REFERENCES Subjects(Id)
);
GO

IF NOT EXISTS (SELECT 1 FROM Departments)
INSERT INTO Departments (Name) VALUES
(N'Розробка програмного забезпечення'),
(N'Штучний інтелект'),
(N'Кібербезпека'),
(N'Аналіз даних'),
(N'Системний аналіз');

IF NOT EXISTS (SELECT 1 FROM Groups)
INSERT INTO Groups (GroupName, FacultyId) VALUES
(N'30ПР11', 1),
(N'30ПР12', 1),
(N'30AI11', 2),
(N'30AI12', 2),
(N'30DS11', 3),
(N'30CS11', 4),
(N'30CS21', 4);

IF NOT EXISTS (SELECT 1 FROM Subjects)
INSERT INTO Subjects (Name) VALUES
(N'Програмування на C#'),
(N'Python та аналіз даних'),
(N'Машинне навчання'),
(N'Бази даних'),
(N'Комп’ютерні мережі'),
(N'Кібербезпека'),
(N'Комп’ютерний зір'),
(N'Алгоритми та структури даних'),
(N'Веб-розробка');

IF NOT EXISTS (SELECT 1 FROM Teachers)
INSERT INTO Teachers (LastName, FirstName, BirthDate, DepartmentId) VALUES
(N'Іваненко', N'Олег', '1980-05-10', 1),
(N'Іваненко', N'Олег', '1982-03-12', 2),
(N'Іваненко', N'Анна', '1985-07-15', 3),
(N'Петренко', N'Марія', '1975-03-22', 2),
(N'Петренко', N'Надія', '1988-01-01', 1),
(N'Сидоренко', N'Ігор', '1988-11-01', 1),
(N'Коваленко', N'Микита', '1985-07-15', 3),
(N'Мельник', N'Дмитро', '1990-09-09', 4),
(N'Шевченко', N'Оксана', '1982-12-01', NULL),
(N'Бондар', N'Юрій', '1978-06-18', 2);

IF NOT EXISTS (SELECT 1 FROM TeachersSubjects)
INSERT INTO TeachersSubjects VALUES
(1,1),(1,4),(1,7),
(2,3),(2,2),
(3,1),(3,8),
(4,6),
(5,2),(5,3),
(6,5),
(7,3),(7,2),
(8,6);

IF NOT EXISTS (SELECT 1 FROM Students)
INSERT INTO Students (FirstName, LastName, BirthDate, Grants, Email, GroupId) VALUES
(N'Андрій', N'Коваль', '2003-01-10', 1200, 's1@mail.com', 1),
(N'Олена', N'Шевченко', '2002-02-15', 1300, 's3@mail.com', 1),
(N'Олена', N'Шевченко', '2003-03-16', 1100, 's4@mail.com', 2),
(N'Ігор', N'Бондар', '2003-03-20', 1100, 's5@mail.com', 2),
(N'Вадим', N'Бондар', '2002-01-01', 900, 's6@mail.com', 3),
(N'Марія', N'Ткаченко', '2004-04-25', 1000, 's7@mail.com', 2),
(N'Марія', N'Василюк', '2004-04-25', 1000, 's8@mail.com', 3),
(N'Світлана', N'Мельник', '2002-05-30', 1400, 's9@mail.com', 3),
(N'Олексій', N'Гнатюк', '2003-06-11', 900, 's10@mail.com', 3),
(N'Наталія', N'Романюк', '2001-07-19', 1500, 's11@mail.com', 4),
(N'Василь', N'Кравець', '2002-08-08', 800, 's12@mail.com', 4),
(N'Юлія', N'Лисенко', '2003-09-09', 1250, 's13@mail.com', 5),
(N'Максим', N'Дяченко', '2004-10-10', 1000, 's14@mail.com', 5),
(N'Тарас', N'Поліщук', '2002-11-11', 1100, 's15@mail.com', 1),
(N'Ірина', N'Савчук', '2003-12-12', 1300, 's16@mail.com', 2),
(N'Сергій', N'Давидюк', '2004-07-12', NULL, 's16@mail.com', NULL),
(N'Ярослав', N'Шевченко', '2004-07-12', NULL, 's16@mail.com', NULL);

IF NOT EXISTS (SELECT 1 FROM Achievements)
INSERT INTO Achievements (StudentId, SubjectId, Assesment) VALUES
(1,1,10),(1,2,9),(1,3,8),
(2,1,10),(2,4,10),
(3,2,7),(3,3,6),
(4,1,5),(4,2,6),
(5,3,9),(5,4,8),
(6,2,4),(6,3,5),
(7,3,10),(7,2,10),(7,1,9),
(8,4,6),
(9,5,8),(9,6,7),
(10,1,5),
(11,7,9),(11,1,8),
(12,2,10),
(15,4,4),(15,1,7);
