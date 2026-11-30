USE FullAcademy2;
GO

IF COL_LENGTH('Groups', 'Students') IS NULL
    ALTER TABLE Groups ADD Students INT NOT NULL CONSTRAINT DF_Groups_Students2 DEFAULT (20);
GO

DELETE FROM GroupsLectures;
DELETE FROM GroupsCurators;
DELETE FROM Groups;
DELETE FROM Lectures;
DELETE FROM Departments;
DELETE FROM Teachers;
DELETE FROM Subjects;
DELETE FROM Faculties;
DELETE FROM Curators;

DBCC CHECKIDENT ('GroupsLectures', RESEED, 0);
DBCC CHECKIDENT ('GroupsCurators', RESEED, 0);
DBCC CHECKIDENT ('Groups', RESEED, 0);
DBCC CHECKIDENT ('Lectures', RESEED, 0);
DBCC CHECKIDENT ('Departments', RESEED, 0);
DBCC CHECKIDENT ('Teachers', RESEED, 0);
DBCC CHECKIDENT ('Subjects', RESEED, 0);
DBCC CHECKIDENT ('Faculties', RESEED, 0);
DBCC CHECKIDENT ('Curators', RESEED, 0);
GO

INSERT INTO Curators (Name, Surname) VALUES
(N'Олександр', N'Коваленко'),
(N'Ірина', N'Бондаренко'),
(N'Дмитро', N'Ткаченко'),
(N'Наталія', N'Мельник'),
(N'Сергій', N'Шевченко'),
(N'Олена', N'Бойко'),
(N'Андрій', N'Кравченко'),
(N'Тетяна', N'Олійник'),
(N'Максим', N'Савченко'),
(N'Вікторія', N'Поліщук'),
(N'Роман', N'Мороз'),
(N'Юлія', N'Лисенко'),
(N'Артем', N'Марченко'),
(N'Світлана', N'Руденко'),
(N'Павло', N'Петренко');

INSERT INTO Faculties (Financing, Name) VALUES
(50000.00, N'Computer Science'),
(40000.00, N'Software Engineering'),
(35000.00, N'Cybersecurity'),
(60000.00, N'Applied Mathematics'),
(30000.00, N'System Analysis'),
(45000.00, N'Artificial Intelligence'),
(25000.00, N'Data Engineering'),
(55000.00, N'Computer Engineering'),
(20000.00, N'Web Technologies'),
(32000.00, N'Network Technologies'),
(28000.00, N'Mobile Development'),
(42000.00, N'Cloud Computing'),
(38000.00, N'Bioinformatics'),
(27000.00, N'Robotics'),
(31000.00, N'Game Development');

INSERT INTO Subjects (Name) VALUES
(N'Database Theory'),
(N'Algorithms and Data Structures'),
(N'Object-Oriented Programming'),
(N'Operating Systems'),
(N'Computer Networks'),
(N'Web Programming'),
(N'Discrete Mathematics'),
(N'Machine Learning'),
(N'Computer Architecture'),
(N'Software Testing'),
(N'Information Security'),
(N'UI/UX Design'),
(N'Cloud Technologies'),
(N'Mobile Applications'),
(N'Functional Programming');

INSERT INTO Teachers (Name, Salary, Surname) VALUES
(N'Samantha', 3500.00, N'Adams'),
(N'Dave', 3200.00, N'McQueen'),
(N'Jack', 2900.00, N'Underhill'),
(N'Michael', 4100.00, N'Brown'),
(N'Sarah', 2700.00, N'Davis'),
(N'David', 3800.00, N'Miller'),
(N'Jessica', 3100.00, N'Wilson'),
(N'Daniel', 3400.00, N'Moore'),
(N'Laura', 2600.00, N'Taylor'),
(N'Robert', 4500.00, N'Anderson'),
(N'Sophia', 2850.00, N'Thomas'),
(N'James', 3600.00, N'Jackson'),
(N'Olivia', 3300.00, N'White'),
(N'William', 3900.00, N'Harris'),
(N'Emma', 3050.00, N'Martin');

INSERT INTO Departments (Financing, Name, FacultyId) VALUES
(30000.00, N'Software Development', 1),
(35000.00, N'Information Systems', 1),
(45000.00, N'Software Design', 2),
(20000.00, N'Data Protection', 3),
(50000.00, N'Higher Mathematics', 4),
(35000.00, N'System Modeling', 5),
(25000.00, N'Neural Networks', 6),
(30000.00, N'Big Data', 7),
(40000.00, N'Microprocessors', 8),
(15000.00, N'Frontend Development', 9),
(22000.00, N'Telecommunications', 10),
(18000.00, N'iOS and Android', 11),
(30000.00, N'Cloud Services', 12),
(24000.00, N'Genomic Analysis', 13),
(19000.00, N'Mechatronics', 14);

INSERT INTO Groups (Name, Year, Students, DepartmentId) VALUES
(N'P107', 1, 25, 1),
(N'CS-201', 2, 30, 1),
(N'IS-501', 5, 18, 2),
(N'SE-301', 3, 28, 3),
(N'SE-502', 5, 15, 3),
(N'CB-102', 1, 32, 4),
(N'AM-401', 4, 22, 5),
(N'AM-503', 5, 19, 5),
(N'SA-202', 2, 27, 6),
(N'AI-303', 3, 24, 7),
(N'BD-402', 4, 21, 8),
(N'CE-504', 5, 16, 9),
(N'WT-105', 1, 35, 10),
(N'NT-205', 2, 29, 11),
(N'MD-305', 3, 20, 12);

INSERT INTO Lectures (LectureRoom, SubjectId, TeacherId) VALUES
(N'D201', 1, 2),
(N'A201', 2, 1),
(N'D201', 3, 3),
(N'C305', 1, 2),
(N'B103', 4, 3),
(N'D101', 5, 5),
(N'A104', 6, 6),
(N'B202', 7, 7),
(N'C102', 8, 8),
(N'D204', 9, 9),
(N'A301', 10, 10),
(N'B103', 11, 11),
(N'C201', 12, 12),
(N'D302', 13, 13),
(N'A405', 14, 14);

INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
(11, 11), (12, 12), (13, 13), (14, 14), (15, 15);

INSERT INTO GroupsLectures (DayOfWeek, GroupId, LectureId) VALUES
(1, 1, 1),
(2, 1, 3),
(3, 2, 2),
(4, 3, 4),
(5, 4, 5),
(1, 5, 6),
(2, 6, 7),
(3, 7, 8),
(4, 8, 9),
(5, 9, 10),
(6, 10, 11),
(7, 11, 12),
(1, 12, 13),
(2, 13, 14),
(3, 14, 15);
