--SELECT columnName1, columnName2,...
--FROM tableName
--UNION [ALL]
--SELECT columnName1, columnName2,...
--FROM tableName;

--отримати студентів та викладачів, що народилися влітку, при цьому результуючий набір буде відсортовано за їхньою датою народження:
SELECT LastName + ' ' + FirstName + ' Student'
AS FullName FROM Students
UNION
SELECT LastName + ' ' + FirstName + ' Teacher'
AS FullName FROM Teachers
ORDER BY FullName;


--отримати студентів та викладачів, що народилися влітку, при цьому результуючий набір буде відсортовано за їхньою датою народження:
SELECT FirstName + ' ' + LastName AS FullName, BirthDate
FROM Students
WHERE MONTH(BirthDate) > 5 AND MONTH(BirthDate) < 9
UNION
SELECT FirstName + ' ' + LastName, BirthDate
FROM Teachers
WHERE MONTH(BirthDate) >5 AND MONTH(BirthDate) <9
ORDER BY BirthDate;

-- вивести дані про викладачів і студентів, які викладають та вивчають предмет 'Бази даних'

SELECT LastName + ' ' + FirstName + ' Student' AS FullName
FROM Students
JOIN Achievements AS A ON Students.Id = A.StudentId
JOIN Subjects AS S ON S.Id = A.SubjectId
WHERE S.Name = N'Бази даних'

UNION

SELECT LastName + ' ' + FirstName + ' Teacher' AS FullName
FROM Teachers
JOIN TeachersSubjects AS TS ON Teachers.Id = TS.TeacherId
JOIN Subjects AS S ON S.Id = TS.SubjectId
WHERE S.Name = N'Бази даних'
ORDER BY FullName;
