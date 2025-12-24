CREATE DATABASE Restoran
USE Restoran
CREATE TABLE Meals
(
    Id INT PRIMARY KEY IDENTITY,
    Price DECIMAL(18,2)
)
ALTER TABLE Meals 
ADD [Name] NVARCHAR(50)
CREATE TABLE Tables
(
    Id INT PRIMARY KEY IDENTITY,
    No INT
)
CREATE TABLE Orders
(
    Id INT PRIMARY KEY IDENTITY,
    MealsId INT FOREIGN KEY REFERENCES Meals(Id),
    TablesId INT FOREIGN KEY REFERENCES Tables(Id),
    Dates DATE
)
INSERT INTO Meals
    (Price)
VALUES
    (12.50),
    (8.99),
    (15.00);

INSERT INTO Tables
    (No)
VALUES
    (1),
    (2),
    (3);

INSERT INTO Orders
    (MealsId, TablesId, Dates)
VALUES
    (1, 2, '2025-01-10'),
    (2, 1, '2025-01-11'),
    (3, 3, '2025-01-12');

SELECT *
FROM Meals
INSERT INTO Meals
    ([Name], Price)
VALUES
    (N'Pizza', 12.50),
    (N'Burger', 8.99),
    (N'Pasta', 14.00);

SELECT t.*, (SELECT COUNT(*)
    FROM Orders o
    WHERE o.TablesId=t.Id ) AS OrdersCount
FROM Tables t
SELECT m.*, (SELECT COUNT(*)
    FROM Orders o
    WHERE o.MealsId=m.Id) AS MealsOrderCount
FROM Meals m
SELECT o.*, m.[Name] MealsName, t.[No] TablesNo
FROM Orders o
    JOIN Meals m
    ON o.MealsId=m.Id
    JOIN Tables t
    ON o.TablesId=t.Id

SELECT ta.* , (SELECT SUM(Price)
    FROM Meals m
        JOIN Orders o
        ON o.MealsId=m.Id
        JOIN Tables t
        ON t.Id=O.TablesId
    WHERE t.Id=ta.Id
) Totalprice
FROM Tables ta
    JOIN Orders o
    ON O.TablesId=Ta.Id
    JOIN Meals m
    ON o.MealsId=m.Id




