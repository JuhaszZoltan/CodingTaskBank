-- Gyógyfürdők (ThermalBaths)
-- SQL Server (LocalDB) szkript. A fürdők, a települések és az árak kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'ThermalBaths') IS NOT NULL
BEGIN
    ALTER DATABASE ThermalBaths SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ThermalBaths;
END
GO

CREATE DATABASE ThermalBaths;
GO

USE ThermalBaths;
GO

CREATE TABLE WaterTypes (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    IsForBathing BIT NOT NULL,           -- 1: fürdésre való, 0: csak ivókúrára
    CONSTRAINT UQ_WaterTypes_Name UNIQUE (Name)
);

CREATE TABLE Baths (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(80) NOT NULL,
    Town NVARCHAR(50) NOT NULL,
    WaterTypeId INT NOT NULL,
    Temperature INT NOT NULL,            -- a medence vize, Celsius-fok
    TicketPrice INT NOT NULL,            -- napijegy ára forintban
    CONSTRAINT FK_Baths_WaterTypes FOREIGN KEY (WaterTypeId) REFERENCES WaterTypes(Id)
);
GO

INSERT INTO WaterTypes (Name, IsForBathing) VALUES
(N'kénes', 1),
(N'keserűvíz', 0),
(N'jódos-brómos', 1),
(N'savanyúvíz', 0),
(N'radonos', 1),
(N'konyhasós', 1);

INSERT INTO Baths (Name, Town, WaterTypeId, Temperature, TicketPrice) VALUES
(N'Platános Gyógyfürdő', N'Hévkút', 1, 36, 3200),
(N'Aranyhal Fürdő', N'Sósvölgy', 6, 34, 2600),
(N'Rétvíz Termálfürdő', N'Rétvíz', 3, 38, 2900),
(N'Barlangszáj Fürdő', N'Kőkapu', 5, 31, 4500),
(N'Napsugár Gyógyfürdő', N'Hévkút', 1, 33, 2400),
(N'Vadkacsa Strand és Gyógyfürdő', N'Nádasrév', 3, 30, 1900),
(N'Gőzfelhő Fürdőház', N'Kőkapu', 6, 39, 5200),
(N'Kisbékás Családi Fürdő', N'Rétvíz', 3, 35, 2100);
GO
