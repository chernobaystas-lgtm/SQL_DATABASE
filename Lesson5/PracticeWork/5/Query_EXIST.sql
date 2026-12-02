USE University_5;

-- Студенти, які мають хоча б одну оцінку
SELECT * FROM Students;
select * from Achievements;

SELECT s.Id, FirstName, LastName
FROM Students s
WHERE EXISTS (
    SELECT 1
    FROM Achievements a
    WHERE a.StudentId = s.Id

);

--Знайти студентів, які мають оцінку > 8


SELECT Id, FirstName, LastName
FROM Students s
WHERE
     EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment > 8
    );


--Знайти студентів, які мають оцінку з предмета 'Бази даних'

SELECT Id, FirstName, LastName
FROM Students s
WHERE
    EXISTS (
        SELECT 1 FROM Achievements a
        Join Subjects sub ON a.SubjectId = sub.Id
        WHERE a.StudentId = s.Id AND sub.Name = N'Бази даних'
    );

-- Студенти без оцінок
SELECT Id,FirstName, LastName
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Achievements a
    WHERE a.StudentId = s.Id
);

--Знайти студентів, які не мають оцінки 10


SELECT Id, FirstName, LastName
FROM Students s
WHERE
    Not EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment = 10
    );


--Знайти студентів, які не мають оцінок нижче 6


SELECT Id, FirstName, LastName
FROM Students s
WHERE
    Not EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment < 6
    );


-- Студенти, у яких є оцінка 10, але немає інших оцінок
SELECT Id, FirstName, LastName
FROM Students s
WHERE
    EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment = 10
    )
    AND
    NOT EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment <> 10
    );

-- Знайти студентів, у яких є оцінка < 6

SELECT Id, FirstName, LastName
FROM Students s
WHERE
     EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND a.Assesment < 6
    );


-- Знайти студентів, у яких є тільки оцінки  10 і 9


SELECT Id, FirstName, LastName
FROM Students s
WHERE
     EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id
    )
    AND
    NOT EXISTS (
        SELECT 1 FROM Achievements a
        WHERE a.StudentId = s.Id AND
         a.Assesment NOT BETWEEN 9 AND 10
    );



-- Повертає студентів, які мають оцінку 10
SELECT FirstName, LastName
FROM Students
WHERE Id IN (
    SELECT StudentId
    FROM Achievements
    WHERE Assesment = 10
);


-- ANY (або SOME) - умова має виконуватись хоча б для одного елемента множини

-- Повертає студентів, які мають оцінку 10
SELECT FirstName, LastName
FROM Students
WHERE Id=ANY (
    SELECT StudentId
    FROM Achievements
    WHERE Assesment = 10
);

--Повертає ті оцінки студентів, які більші за середній бал якого-небудь зі студентів студента.
SELECT FirstName, LastName, Assesment
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
  AND Assesment > ANY (
      SELECT AVG(Assesment)
      FROM Achievements
      GROUP BY StudentId
  );





--ALL - умова має виконуватись для кожного елемента множини


--Повертає ті оцінки студентів, які більші за середній бал КОЖНОГО студента.
SELECT FirstName, LastName, Assesment
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
  AND Assesment >= ALL (
      SELECT AVG(Assesment)
      FROM Achievements
      GROUP BY StudentId
  );

-- Знайти студентів, у яких дата народження менша за будь-якого викладача

SELECT FirstName, LastName, Assesment
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
  AND BirthDate < ANY (
      SELECT BirthDate
      FROM Teachers
  );



-- Знайти студентів, у яких оцінка більша за всі оцінки конкретного студента

SELECT FirstName, LastName, Assesment
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
  AND a.Assesment > ALL (
      SELECT Assesment
      FROM Achievements a2
      WHERE a2.StudentId = 1
  );


-- Знайти студентів, у яких є оцінка за предмет із середнім > 8
SELECT FirstName, LastName
FROM Students s
WHERE EXISTS (
    SELECT 1
    FROM Achievements a
    WHERE a.StudentId = s.Id
    GROUP BY a.SubjectId
    HAVING AVG(a.Assesment) > 8
);


-- Знайти студентів, які мають оцінку за предмет з ≥ 2 оцінками

SELECT FirstName, LastName, Assesment
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
  AND a.SubjectId = ANY (
      SELECT a2.SubjectId
      FROM Achievements a2
      GROUP BY a2.SubjectId
      Having COUNT(a2.Assesment) >= 2
  );

-- Знайти студентів, у яких середня оцінка > 7

SELECT FirstName, LastName
FROM Students s
WHERE EXISTS (
    SELECT 1
    FROM Achievements a
    WHERE a.StudentId = s.Id
    HAVING AVG(a.Assesment) > 7
);


-- Повертає студентів, у яких є хоча б один предмет без оцінки
SELECT FirstName, LastName
FROM Students s
WHERE EXISTS (
    SELECT 1
    FROM Subjects sub
    WHERE NOT EXISTS (
        SELECT 1
        FROM Achievements a
        WHERE a.StudentId = s.Id
          AND a.SubjectId = sub.Id
    )
);

-- Повертає студентів, у яких є оцінки за всі предмети
SELECT FirstName, LastName
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Subjects sub
    WHERE NOT EXISTS (
        SELECT 1
        FROM Achievements a
        WHERE a.StudentId = s.Id
          AND a.SubjectId = sub.Id
    )
);


-- Знайти студентів, які мають оцінки з усіх предметів групи

SELECT FirstName, LastName
FROM Students s, Achievements a
WHERE s.Id = a.StudentId
GROUP BY s.Id, s.FirstName, s.LastName
HAVING COUNT(DISTINCT a.SubjectId) = (SELECT COUNT(*) FROM Subjects);


    -- Знайти групи, де всі студенти мають оцінки
SELECT G.GroupName
FROM Groups G
WHERE EXISTS (
    SELECT 1
    FROM Students S
    WHERE S.GroupId = G.Id
)
AND 1 <= ALL (
    SELECT (
        SELECT COUNT(*)
        FROM Achievements A
        WHERE A.StudentId = S.Id
    )
    FROM Students S
    WHERE S.GroupId = G.Id
);
