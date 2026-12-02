Use SuperPuper_Academy
GO

-- №1 Вивести назви аудиторій, де читає лекції викладач «Edward Hopper».

Select DISTINCT
    LR.Name
From LectureRooms LR
Join Schedules Sh on LR.Id = Sh.LectureRoomId
JOIN Lectures AS Ls ON Sh.LectureId = Ls.Id
Join Teachers T on Ls.TeacherId = T.Id
Where T.Name = N'Edward' And T.Surname = N'Hopper';

-- №2 Вивести прізвища асистентів, які читають лекції у групі «F505».

SELECT DISTINCT T.Surname
FROM Assistants AS A
JOIN Teachers AS T ON A.TeacherId = T.Id
JOIN Lectures AS L ON T.Id = L.TeacherId
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
WHERE G.Name = N'F505';

-- №3 Вивести дисципліни, які читає викладач «Alex Carmack» для груп 5 курсу.

SELECT DISTINCT
S.Name
FROM Subjects AS S
JOIN Lectures AS L ON S.Id = L.SubjectId
JOIN Teachers AS T ON L.TeacherId = T.Id
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
WHERE T.Name = N'Alex' AND T.Surname = N'Carmack' AND G.Year = 5;


-- №4 Вивести прізвища викладачів, які не читають лекції у понеділок.

SELECT DISTINCT T.Surname
from Teachers AS T
Where not exists (
    SELECT 1
    FROM Lectures AS L
    JOIN Schedules AS S ON L.Id = S.LectureId
    WHERE L.TeacherId = T.Id AND S.DayOfWeek = 1
);

-- №5 Вивести назви аудиторій, із зазначенням їх корпусів, у яких немає лекцій у середу другого тижня на третій парі.
SELECT
    LR.Name AS [Lecture Room],
    LR.Building
FROM LectureRooms AS LR
WHERE NOT EXISTS (
    SELECT 1
    FROM Schedules AS S
    WHERE S.LectureRoomId = LR.Id
      AND S.DayOfWeek = 3
      AND S.Week = 2
      AND S.Class = 3
);

-- №6 Вивести повні імена викладачів факультету «Computer Science», які не курирують групи кафедри «Software Development».
SELECT DISTINCT T.Name + ' ' + T.Surname AS [Full Name]
FROM Teachers AS T
JOIN Lectures AS L ON T.Id = L.TeacherId
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
JOIN Departments AS D ON G.DepartmentId = D.Id
JOIN Faculties AS F ON D.FacultyId = F.Id
WHERE F.Name = N'Computer Science'
  AND NOT EXISTS (
      SELECT 1
      FROM Curators AS C
      JOIN GroupsCurators AS GC ON C.Id = GC.CuratorId
      JOIN Groups AS G2 ON GC.GroupId = G2.Id
      JOIN Departments AS D2 ON G2.DepartmentId = D2.Id
      WHERE C.TeacherId = T.Id
        AND D2.Name = N'Software Development'
  );

-- №7 Вивести список номерів усіх корпусів, які є у таблицях факультетів, кафедр та аудиторій.
SELECT Building FROM Faculties
UNION
SELECT Building FROM Departments
UNION
SELECT Building FROM LectureRooms;

-- №8 Вивести повні імена викладачів у такому порядку: декани факультетів, завідувачі кафедр, викладачі, куратори, асистенти.
SELECT FullName
FROM (
    SELECT 1 AS SortOrder, T.Name + ' ' + T.Surname AS FullName
    FROM Deans AS D
    JOIN Teachers AS T ON D.TeacherId = T.Id
    UNION ALL
    SELECT 2 AS SortOrder, T.Name + ' ' + T.Surname AS FullName
    FROM Heads AS H
    JOIN Teachers AS T ON H.TeacherId = T.Id
    UNION ALL
    SELECT 3 AS SortOrder, T.Name + ' ' + T.Surname AS FullName
    FROM Teachers AS T
    UNION ALL
    SELECT 4 AS SortOrder, T.Name + ' ' + T.Surname AS FullName
    FROM Curators AS C
    JOIN Teachers AS T ON C.TeacherId = T.Id
    UNION ALL
    SELECT 5 AS SortOrder, T.Name + ' ' + T.Surname AS FullName
    FROM Assistants AS A
    JOIN Teachers AS T ON A.TeacherId = T.Id
) AS AllRoles
ORDER BY SortOrder;

-- №9 Вивести дні тижня (без повторень), в які є заняття в аудиторіях «A311» та «A104» корпусу 6.
-- (Примітка: у нашій базі через обмеження CHECK Building BETWEEN 1 AND 5 для A311 та A104 записано корпус 5; якщо потрібен саме 6, заміни 5 на 6)
SELECT DISTINCT S.DayOfWeek
FROM Schedules AS S
JOIN LectureRooms AS LR ON S.LectureRoomId = LR.Id
WHERE LR.Name IN (N'A311', N'A104')
  AND LR.Building = 5;
