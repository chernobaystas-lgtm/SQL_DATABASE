
-- №1 Вивести кількість палат, місткість яких більша за 10.

/* Select *
From Wards;


SELECT COUNT(*) AS [Wards Count]
FROM Wards
Where Places > 10; */


-- №2 Вивести назви корпусів та кількість палат у кожному з них.

/* Select
    D.Building,
    Count(*) As [Wards Count]
From Departments As D
Join Wards As W On  D.Id = W.DepartmentId
GROUP BY D.Building; */


-- №3 Вивести назви відділень та кількість палат у кожному з них.

/* Select
    D.Name,
    Count(*) As [Wards Count]
From Departments As D
Join Wards As W On  D.Id = W.DepartmentId
GROUP BY D.Id, D.NAme, D.Building; */

-- №4 Вивести назви відділень та сумарну надбавку лікарів у кожному з них.

/* Select
    Dep.Name,
    Sum(Doc.Premium) As [Doctors premium]
From Departments As Dep
Join Wards As W ON Dep.Id = W.DepartmentId
Join DoctorsExaminations As DE On De.WardId = W.Id
Join Doctors As Doc ON DE.DoctorId = Doc.Id
GROUP BY Dep.Id, Dep.Name; */


-- №5 Вивести назви відділень, у яких проводять обстеження 5 та більше лікарів.

/* SELECT Dep.Name
FROM Departments AS Dep
JOIN Wards AS W ON Dep.Id = W.DepartmentId
JOIN DoctorsExaminations AS DE ON DE.WardId = W.Id
GROUP BY Dep.Id, Dep.Name
HAVING COUNT(DISTINCT DE.DoctorId) >= 5; */


-- №6 Вивести кількість лікарів та їх сумарну зарплату (сума ставки та надбавки).

/* SELECT
  Count(*) As [Doctor Count],
  Sum(Doc.Salary + Doc.Premium)
From Doctors As Doc; */


-- №7 Вивести середню зарплату (сума ставки та надбавки) лікарів.

/* SELECT
  AVG(Doc.Salary + Doc.Premium) As [AVG Doctor`s salary]
From Doctors As Doc; */


-- №8 Вивести назви палат із мінімальною місткістю.

/* SELECT W.Name AS [Ward]
FROM Wards AS W
WHERE W.Places = (SELECT MIN(Places) FROM Wards); */


-- №9 Вивести в яких із корпусів 1, 6, 7 та 8, сумарна кількість місць у палатах перевищує 100. При цьому враховувати лише палати з кількістю місць більше 10.

/* SELECT D.Building
FROM Departments AS D
JOIN Wards AS W ON D.Id = W.DepartmentId
WHERE D.Building IN (1, 6, 7, 8) AND W.Places > 10
GROUP BY D.Building
HAVING SUM(W.Places) > 100; */
