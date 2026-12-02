USE SuperPuper_Academy;
GO

INSERT INTO Teachers (Name, Surname) VALUES
(N'Edward', N'Hopper'),
(N'Alex', N'Carmack'),
(N'Samantha', N'Adams'),
(N'Dave', N'McQueen'),
(N'Jack', N'Underhill'),
(N'Michael', N'Brown'),
(N'Sarah', N'Davis'),
(N'David', N'Miller'),
(N'Jessica', N'Wilson'),
(N'Daniel', N'Moore'),
(N'Laura', N'Taylor'),
(N'Robert', N'Anderson'),
(N'Sophia', N'Thomas'),
(N'James', N'Jackson'),
(N'Olivia', N'White');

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

INSERT INTO LectureRooms (Building, Name) VALUES
(5, N'A311'),
(5, N'A104'),
(1, N'D201'),
(1, N'B103'),
(2, N'C305'),
(2, N'A201'),
(3, N'D101'),
(3, N'B202'),
(4, N'C102'),
(4, N'D204'),
(1, N'A301'),
(2, N'C201'),
(3, N'D302'),
(4, N'A405'),
(5, N'B501');

INSERT INTO Assistants (TeacherId) VALUES
(3), (4), (5), (6), (7),
(8), (9), (10), (11), (12),
(13), (14), (15), (1), (2);

INSERT INTO Curators (TeacherId) VALUES
(4), (5), (6), (7), (8),
(9), (10), (11), (12), (13),
(14), (15), (1), (2), (3);

INSERT INTO Deans (TeacherId) VALUES
(6), (7), (8), (9), (10),
(11), (12), (13), (14), (15),
(1), (2), (3), (4), (5);

INSERT INTO Heads (TeacherId) VALUES
(8), (9), (10), (11), (12),
(13), (14), (15), (1), (2),
(3), (4), (5), (6), (7);

INSERT INTO Faculties (Building, Name, DeanId) VALUES
(1, N'Computer Science', 1),
(2, N'Software Engineering', 2),
(3, N'Cybersecurity', 3),
(4, N'Applied Mathematics', 4),
(5, N'System Analysis', 5),
(1, N'Artificial Intelligence', 6),
(2, N'Data Engineering', 7),
(3, N'Computer Engineering', 8),
(4, N'Web Technologies', 9),
(5, N'Network Technologies', 10),
(1, N'Mobile Development', 11),
(2, N'Cloud Computing', 12),
(3, N'Bioinformatics', 13),
(4, N'Robotics', 14),
(5, N'Game Development', 15);

INSERT INTO Departments (Building, Name, FacultyId, HeadId) VALUES
(1, N'Software Development', 1, 1),
(1, N'Information Systems', 1, 2),
(2, N'Software Design', 2, 3),
(3, N'Data Protection', 3, 4),
(4, N'Higher Mathematics', 4, 5),
(5, N'System Modeling', 5, 6),
(1, N'Neural Networks', 6, 7),
(2, N'Big Data', 7, 8),
(3, N'Microprocessors', 8, 9),
(4, N'Frontend Development', 9, 10),
(5, N'Telecommunications', 10, 11),
(1, N'iOS and Android', 11, 12),
(2, N'Cloud Services', 12, 13),
(3, N'Genomic Analysis', 13, 14),
(4, N'Mechatronics', 14, 15);

INSERT INTO Groups (Name, Year, DepartmentId) VALUES
(N'F505', 5, 1),
(N'CS-501', 5, 1),
(N'IS-201', 2, 2),
(N'SE-301', 3, 3),
(N'SE-502', 5, 3),
(N'CB-102', 1, 4),
(N'AM-401', 4, 5),
(N'AM-503', 5, 5),
(N'SA-202', 2, 6),
(N'AI-303', 3, 7),
(N'BD-402', 4, 8),
(N'CE-504', 5, 9),
(N'WT-105', 1, 10),
(N'NT-205', 2, 11),
(N'MD-305', 3, 12);

INSERT INTO Lectures (SubjectId, TeacherId) VALUES
(1, 1),  -- 1: Edward Hopper
(2, 1),  -- 2: Edward Hopper
(3, 2),  -- 3: Alex Carmack (для 5 курса)
(4, 2),  -- 4: Alex Carmack (для 5 курса)
(5, 3),  -- 5: Samantha Adams (AssistantId = 1, читает у F505)
(6, 4),  -- 6: Dave McQueen (AssistantId = 2, читает у F505)
(7, 5),
(8, 6),
(9, 7),
(10, 8),
(11, 9),
(12, 10),
(13, 11),
(14, 12),
(15, 13);

INSERT INTO GroupsCurators (GroupId, CuratorId) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
(11, 11), (12, 12), (13, 13), (14, 14), (15, 15);

INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(1, 5),  -- F505 + Samantha Adams (ассистент)
(1, 6),  -- F505 + Dave McQueen (ассистент)
(1, 3),  -- F505 (5 курс) + Alex Carmack
(2, 4),  -- CS-501 (5 курс) + Alex Carmack
(1, 1),  -- F505 + Edward Hopper
(3, 2),
(4, 7),
(5, 8),
(6, 9),
(7, 10),
(8, 11),
(9, 12),
(10, 13),
(11, 14),
(12, 15);

INSERT INTO Schedules (Class, DayOfWeek, Week, LectureId, LectureRoomId) VALUES
(1, 1, 1, 1, 1),  -- Edward Hopper в A311 (Понедельник)
(2, 3, 2, 2, 2),  -- Edward Hopper в A104 (Среда, 2 неделя, 2 пара)
(3, 3, 2, 3, 3),  -- Alex Carmack в D201 (Среда, 2 неделя, 3 пара -> значит A311 и A104 свободны!)
(4, 5, 1, 4, 1),  -- Alex Carmack в A311 (Пятница)
(1, 2, 1, 5, 2),  -- Samantha Adams в A104 (Вторник)
(2, 4, 1, 6, 4),
(3, 1, 2, 7, 5),
(4, 2, 2, 8, 6),
(5, 3, 3, 9, 7),
(6, 4, 3, 10, 8),
(1, 5, 4, 11, 9),
(2, 6, 4, 12, 10),
(3, 1, 5, 13, 11),
(4, 2, 5, 14, 12),
(5, 3, 6, 15, 13);
