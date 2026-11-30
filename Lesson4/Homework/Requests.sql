USE FullAcademy2;
GO

-- №1 Вивести кількість викладачів кафедри «Software Development».


/* SELECT COUNT(DISTINCT Th.Id) AS [Teachers Count]
FROM Teachers AS Th
JOIN Lectures AS L ON Th.Id = L.TeacherId
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
JOIN Departments AS D ON G.DepartmentId = D.Id
WHERE D.Name = N'Software Development'; */


-- №2 Вивести кількість лекцій, які читає викладач «Dave McQueen».

/* SELECT COUNT(DISTINCT L.Id) AS [Lectures Count]
FROM Lectures AS L
JOIN Teachers AS Th ON Th.Id = L.TeacherId
Where Th.Name = N'Dave' AND Th.Surname = N'McQueen'; */


-- №3 Вивести кількість занять, які проводяться в аудиторії «D201».

/* SELECT COUNT(*) AS [Classes Count]
FROM GroupsLectures AS GL
JOIN Lectures AS L ON GL.LectureId = L.Id
WHERE L.LectureRoom = N'D201'; */



-- №4 Вивести назви аудиторій та кількість лекцій, що проводяться в них.

/* SELECT
    L.LectureRoom AS [Lecture Room],
    COUNT(*) AS [Lectures Count]
FROM Lectures AS L
GROUP BY L.LectureRoom; */


-- №5 Вивести кількість студентів, які відвідують лекції викладача «Jack Underhill».

/* SELECT SUM(G.Students) AS [Students Count]
FROM Groups AS G
WHERE G.Id IN (
    SELECT DISTINCT GL.GroupId
    FROM GroupsLectures AS GL
    JOIN Lectures AS L ON GL.LectureId = L.Id
    JOIN Teachers AS Th ON L.TeacherId = Th.Id
    WHERE Th.Name = N'Jack' AND Th.Surname = N'Underhill'
); */


-- №6 Вивести середню ставку викладачів факультету «Computer Science».

/* SELECT AVG(Th.Salary) AS [Average Salary]
FROM Teachers AS Th
WHERE Th.Id IN (
    SELECT DISTINCT L.TeacherId
    FROM Lectures AS L
    JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
    JOIN Groups AS G ON GL.GroupId = G.Id
    JOIN Departments AS D ON G.DepartmentId = D.Id
    JOIN Faculties AS F ON D.FacultyId = F.Id
    WHERE F.Name = N'Computer Science'
); */


-- №7 Вивести мінімальну та максимальну кількість студентів серед усіх груп.

/* SELECT
    MIN(Students) AS [Min Students],
    MAX(Students) AS [Max Students]
FROM Groups; */


-- №8 Вивести середній фонд фінансування кафедр.

/* SELECT AVG(Financing) AS [Average Financing]
FROM Departments; */

-- №9 Вивести повні імена викладачів та кількість читаних ними дисциплін.

/* SELECT
    Th.Name + ' ' + Th.Surname AS [Full Name],
    COUNT(DISTINCT L.SubjectId) AS [Subjects Count]
FROM Teachers AS Th
LEFT JOIN Lectures AS L ON Th.Id = L.TeacherId
GROUP BY Th.Id, Th.Name, Th.Surname; */

-- №10 Вивести кількість лекцій щодня протягом тижня.

/* SELECT
    DayOfWeek AS [Day of Week],
    COUNT(*) AS [Lectures Count]
FROM GroupsLectures
GROUP BY DayOfWeek
ORDER BY DayOfWeek; */

-- №11 Вивести номери аудиторій та кількість кафедр, чиї лекції в них читаються.

/* SELECT
    L.LectureRoom AS [Lecture Room],
    COUNT(DISTINCT G.DepartmentId) AS [Departments Count]
FROM Lectures AS L
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
GROUP BY L.LectureRoom; */

-- №12 Вивести назви факультетів та кількість дисциплін, які на них читаються.

/* SELECT
    F.Name AS [Faculty],
    COUNT(DISTINCT L.SubjectId) AS [Subjects Count]
FROM Faculties AS F
LEFT JOIN Departments AS D ON F.Id = D.FacultyId
LEFT JOIN Groups AS G ON D.Id = G.DepartmentId
LEFT JOIN GroupsLectures AS GL ON G.Id = GL.GroupId
LEFT JOIN Lectures AS L ON GL.LectureId = L.Id
GROUP BY F.Id, F.Name; */

-- №13 Вивести кількість лекцій для кожної пари викладач-аудиторія.

/* SELECT
    Th.Name + ' ' + Th.Surname AS [Teacher],
    L.LectureRoom AS [Lecture Room],
    COUNT(*) AS [Lectures Count]
FROM Lectures AS L
JOIN Teachers AS Th ON L.TeacherId = Th.Id
GROUP BY Th.Id, Th.Name, Th.Surname, L.LectureRoom; */
