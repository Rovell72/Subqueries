CREATE DATABASE Academy3;
GO

USE Academy3;
GO


CREATE TABLE Faculties
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Departments
(
    Id INT IDENTITY PRIMARY KEY,
    Building INT NOT NULL CHECK (Building BETWEEN 1 AND 5),
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    FacultyId INT NOT NULL,

    FOREIGN KEY (FacultyId) REFERENCES Faculties(Id)
);


CREATE TABLE Groups
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE,
    Year INT NOT NULL CHECK (Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL,

    FOREIGN KEY (DepartmentId) REFERENCES Departments(Id)
);


CREATE TABLE Students
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> ''),
    Rating INT NOT NULL CHECK (Rating BETWEEN 0 AND 5)
);

CREATE TABLE GroupsStudents
(
    Id INT IDENTITY PRIMARY KEY,
    GroupId INT NOT NULL,
    StudentId INT NOT NULL,

    FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    FOREIGN KEY (StudentId) REFERENCES Students(Id)
);


CREATE TABLE Teachers
(
    Id INT IDENTITY PRIMARY KEY,
    IsProfessor BIT NOT NULL DEFAULT 0,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> ''),
    Salary MONEY NOT NULL CHECK (Salary > 0)
);

CREATE TABLE Subjects
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);



CREATE TABLE Lectures
(
    Id INT IDENTITY PRIMARY KEY,
    Date DATE NOT NULL CHECK (Date <= GETDATE()),
    SubjectId INT NOT NULL,
    TeacherId INT NOT NULL,

    FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    FOREIGN KEY (TeacherId) REFERENCES Teachers(Id)
);


CREATE TABLE GroupsLectures
(
    Id INT IDENTITY PRIMARY KEY,
    GroupId INT NOT NULL,
    LectureId INT NOT NULL,

    FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    FOREIGN KEY (LectureId) REFERENCES Lectures(Id)
);


CREATE TABLE Curators
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> '')
);


CREATE TABLE GroupsCurators
(
    Id INT IDENTITY PRIMARY KEY,
    CuratorId INT NOT NULL,
    GroupId INT NOT NULL,

    FOREIGN KEY (CuratorId) REFERENCES Curators(Id),
    FOREIGN KEY (GroupId) REFERENCES Groups(Id)
);



-- any data
INSERT INTO Faculties (Name) VALUES
('Computer Science'),
('Engineering'),
('Economics');

INSERT INTO Departments (Building, Financing, Name, FacultyId) VALUES
(1, 120000, 'Software Development', 1),
(2, 80000,  'Cyber Security', 1),
(3, 60000,  'Robotics', 2),
(4, 50000,  'Management', 3);

INSERT INTO Groups (Name, Year, DepartmentId) VALUES
('D221', 2, 1),
('D555', 5, 1),
('D556', 5, 1),
('CS101', 1, 2),
('R301', 3, 3);

INSERT INTO Students (Name, Surname, Rating) VALUES
('Ivan','Petrenko',5),
('Oleg','Ivanov',4),
('Anna','Shevchenko',3),
('Maria','Koval',5),
('Denis','Bondar',2),
('Ihor','Tkachenko',4),
('Olena','Melnyk',5),
('Max','Lysenko',3),
('Kate','Marchenko',4),
('Artem','Boyko',5),
('Nazar','Hnatenko',2),
('Sofia','Kravets',5);

INSERT INTO GroupsStudents (GroupId, StudentId) VALUES
(1,1),(1,2),(1,3),(1,4),
(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),
(3,1),(3,3),(3,5),
(4,6),(4,7),
(5,8),(5,9);



INSERT INTO Teachers (IsProfessor, Name, Surname, Salary) VALUES
(1,'John','Smith',5000),
(1,'Michael','Brown',5500),
(0,'Alex','Green',3000),
(0,'Sara','White',3200),
(0,'Tom','Black',2800);

INSERT INTO Subjects (Name) VALUES
('Databases'),
('C++ Programming'),
('Algorithms'),
('Networks'),
('Math');

INSERT INTO Lectures (Date, SubjectId, TeacherId) VALUES
('2024-01-02',1,1),
('2024-01-03',1,1),
('2024-01-04',2,3),
('2024-01-05',2,3),
('2024-01-06',2,3),
('2024-01-07',3,2),
('2024-01-08',3,2),
('2024-01-09',3,2),
('2024-01-10',4,4),
('2024-01-11',4,4),
('2024-01-12',4,4),
('2024-01-13',4,4),
('2024-01-14',5,5);

--еще данные
INSERT INTO Lectures (Date, SubjectId, TeacherId) VALUES
('2024-01-03',1,1),
('2024-01-04',1,1),
('2024-01-05',1,1),
('2024-01-06',1,1),
('2024-01-07',1,1);


INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),
(1,1),(1,2),(1,3),
(3,4),(3,5),
(4,6),
(5,7);

--еще данные
INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(2,14),(2,15),(2,16),(2,17),(2,18);

INSERT INTO Curators (Name, Surname) VALUES
('Olga','Romanova'),
('Peter','Sidorov'),
('Victor','Kozak');

INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES
(1,1),
(2,1),
(3,2);



-- задания 
--111111
SELECT Building
FROM Departments
GROUP BY Building
HAVING SUM(Financing) > 100000;



--2222222
SELECT g.Name
FROM Groups g
JOIN Departments d ON d.Id = g.DepartmentId
JOIN GroupsLectures gl ON gl.GroupId = g.Id
JOIN Lectures l ON l.Id = gl.LectureId
WHERE d.Name = 'Software Development'
  AND g.Year = 5
  AND l.Date BETWEEN '2024-01-01' AND '2024-01-07'
GROUP BY g.Name
HAVING COUNT(*) > 10;


--333333333
SELECT g.Name
FROM Groups g
JOIN GroupsStudents gs ON gs.GroupId = g.Id
JOIN Students s ON s.Id = gs.StudentId
GROUP BY g.Id, g.Name
HAVING AVG(s.Rating) >
(
    SELECT AVG(s2.Rating)
    FROM Groups g2
    JOIN GroupsStudents gs2 ON gs2.GroupId = g2.Id
    JOIN Students s2 ON s2.Id = gs2.StudentId
    WHERE g2.Name = 'D221'
);



SELECT g.Name, AVG(s.Rating) AS AvgRating
FROM Groups g
JOIN GroupsStudents gs ON gs.GroupId = g.Id
JOIN Students s ON s.Id = gs.StudentId
WHERE g.Name = 'D555'
GROUP BY g.Id, g.Name;


SELECT g.Name, AVG(s.Rating) AS AvgRating
FROM Groups g
JOIN GroupsStudents gs ON gs.GroupId = g.Id
JOIN Students s ON s.Id = gs.StudentId
WHERE g.Name = 'D221'
GROUP BY g.Id, g.Name;

--д221 средний рейтинг 4 , а у д555 3 , значит надо сделать д555 выше рейтинга 4 , тогда он будет выше д221 . Коментарии пишу я не ии (на всякий случай)

UPDATE Students
SET Rating = 5
WHERE Id IN (5,6,7,8,9,10,11,12); 



--4444444444
SELECT Surname, Name
FROM Teachers
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Teachers
    WHERE IsProfessor = 1
);




--5555555555
SELECT g.Name
FROM Groups g
JOIN GroupsCurators gc ON gc.GroupId = g.Id
GROUP BY g.Id, g.Name
HAVING COUNT(gc.CuratorId) > 1;