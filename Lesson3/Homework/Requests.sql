USE FullAcademy;
GO


-- №1  Вивести всі можливі пари рядків викладачів та груп.

/* SELECT
    T.Name + ' ' + T.Surname AS [Teacher],
    G.Name AS [Group]
FROM Teachers AS T
CROSS JOIN Groups AS G; */

-- №2  Вивести назви факультетів, на яких фонд фінансування кафедр перевищує фонд фінансування факультету.

/* SELECT F.Name AS [Faculty]
FROM Faculties AS F
JOIN Departments AS D ON F.Id = D.FacultyId
GROUP BY F.Id, F.Name, F.Financing
HAVING SUM(D.Financing) > F.Financing; */

-- №3  Вивести прізвища кураторів груп та назви груп, які вони курують.

/* SELECT
    C.Name + '' + C.Surname AS [FullName],
    G.Name
From Curators AS C
JOIN GroupsCurators AS GC ON C.Id = GC.CuratorId
JOIN Groups AS G ON GC.GroupId = G.Id; */

-- №4  Вивести прізвища викладачів, які читають лекції у групі «P107».

/* SELECT DISTINCT T.Surname AS [Teacher Surname]
FROM Teachers AS T
JOIN Lectures AS L ON T.Id = L.TeacherId
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
WHERE G.Name = N'P107'; */

-- №5  Вивести прізвища викладачів та назви факультетів, на яких вони читають лекції.

/* SELECT
DISTINCT T.Surname AS [Teacher Surname],
F.Name As [Faculty]
FROM Teachers AS T
JOIN Lectures AS L ON T.Id = L.TeacherId
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
JOIN Departments AS D ON G.DepartmentId = D.Id
JOIN Faculties AS F ON D.FacultyId = F.Id; */



-- №6 Виведіть назви кафедр та назви груп, які до них відносяться.

/* SELECT
D.Name As [Department],
G.Name
FROM Departments As D
Join Groups As G ON G.DepartmentId = D.Id */


-- №7 Виведіть назви предметів, які викладає викладач «Samantha Adams».

/* SELECT DISTINCT S.Name
FROM Subjects AS S
JOIN Lectures AS L ON L.SubjectId = S.Id
JOIN Teachers AS T ON L.TeacherId = T.Id
WHERE T.Name = N'Samantha' AND T.Surname = N'Adams'; */


-- №8 Виведіть назви кафедр, на яких викладається предмет «Теорія баз даних».

/* SELECT DISTINCT D.Name
FROM Departments AS D
JOIN Groups AS G ON G.DepartmentId = D.Id
JOIN GroupsLectures AS GL ON GL.GroupId = G.Id
JOIN Lectures AS L ON L.Id = GL.LectureId
JOIN Subjects AS S ON S.Id = L.SubjectId
WHERE S.Name = N'Теорія баз даних'; */


-- №9 Виведіть назви груп, які належать до факультету «Комп'ютерні науки».

/* SELECT G.Name AS [Group]
FROM Groups AS G
JOIN Departments AS D ON G.DepartmentId = D.Id
JOIN Faculties AS F ON D.FacultyId = F.Id
WHERE F.Name = N'Комп''ютерні науки'; */

-- №10 Виведіть назви груп 5-го курсу, а також назви факультетів, до яких вони відносяться.

/* SELECT
    G.Name AS [Group],
    F.Name AS [Faculty]
FROM Groups AS G
JOIN Departments AS D ON G.DepartmentId = D.Id
JOIN Faculties AS F ON D.FacultyId = F.Id
WHERE G.Year = 5; */

-- №11 Вивести прізвища викладачів та лекції, які вони читають (назви дисциплін та груп),
--      причому вивести лише ті лекції, які читаються в аудиторії «B103».

/* SELECT
    T.Surname AS [Teacher Surname],
    S.Name AS [Subject],
    G.Name AS [Group]
FROM Teachers AS T
JOIN Lectures AS L ON T.Id = L.TeacherId
JOIN Subjects AS S ON L.SubjectId = S.Id
JOIN GroupsLectures AS GL ON L.Id = GL.LectureId
JOIN Groups AS G ON GL.GroupId = G.Id
WHERE L.LectureRoom = N'B103'; */
