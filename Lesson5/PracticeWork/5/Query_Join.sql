--SELECT columnName1, columnName2,...
--FROM leftTable LEFT | RIGHT | FULL [OUTER] JOIN rightTable
--ON tableName1.columnName = tableName2.columnName;


--SELECT columnName1, columnName2,...
--FROM tableName1 [INNER] JOIN tableName2
--ON tableName1.columnName = tableName2.columnName;

SELECT * FROM Students;
SELECT * FROM Groups;
--отримати всю інформацію про групи та студентів у цих групах
SELECT *
FROM  Students JOIN Groups
ON Groups.Id = Students.GroupId;

--отримати всю інформацію про відділення та групи

SELECT *
FROM Groups AS G
JOIN Departments AS D ON G.FacultyId = D.Id;



--отримати інформацію про успішність усіх студентів:
SELECT FirstName, LastName, Name AS Subject, Assesment, GroupName
FROM Groups AS G JOIN Students AS S ON G.Id = S.GroupId
JOIN Achievements AS A ON S.Id = A.StudentId
JOIN Subjects AS Sb ON Sb.Id = A.SubjectId;


--отримати оцінки з предметів тільки у студентів потоку  'ПР' та відсортувати отриману інформацію за прізвищами студентів
SELECT LastName, Name AS Subject, Assesment, GroupName
FROM Groups AS G JOIN Students AS S ON G.Id = S.GroupId
JOIN Achievements AS A ON S.Id = A.StudentId
JOIN Subjects AS Sb ON Sb.Id = A.SubjectId
WHERE GroupName LIKE'%ПР%'
ORDER BY LastName;


--отримати інформацію про студентів, які поки що не отримували оцінок.

SELECT FirstName + ' ' + LastName AS FullName
FROM Students
WHERE Id NOT IN(SELECT StudentId FROM Achievements);

SELECT FirstName + ' ' + LastName AS FullName, Assesment
FROM Students AS S LEFT JOIN Achievements AS A
ON S.Id = A.StudentId
WHERE Assesment IS NULL;

--отримати список усіх предметів та інформацію про викладачів, які їх читають.
SELECT [Name] AS [Subject], TS.SubjectId, LastName, FirstName
FROM  Subjects AS S Left JOIN TeachersSubjects AS TS
ON S.Id = TS.SubjectId Right JOIN Teachers AS T
ON T.Id = TS.TeacherId
ORDER BY [Name];

--Вивести назви відділень, де середній бал по факультету не нижче 5

Select D.Name AS Department, AVG(A.Assesment) AS AverageScore
FROM Departments AS D Join Groups AS G ON D.Id = G.FacultyId
Join Students AS S ON G.Id = S.GroupId
Join Achievements AS A ON S.Id = A.StudentId
GROUP BY D.Name
HAVING AVG(A.Assesment) >= 5;

--Вивести назви відділень, де є студенти з середнім балом <8.

Select D.Name AS Department
FROM Departments AS D Join Groups AS G ON D.Id = G.FacultyId
Where EXISTS(
  SELECT 1
  From Students AS S Join Achievements AS A ON S.Id = A.StudentId
  Where S.GroupId = G.Id
  GROUP BY S.Id
  HAVING AVG(A.Assesment) < 8
)
