-- Talált tárgyak (LostProperty)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'LostProperty') IS NOT NULL
BEGIN
    ALTER DATABASE LostProperty SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LostProperty;
END
GO

CREATE DATABASE LostProperty;
GO

USE LostProperty;
GO

CREATE TABLE Items (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(60) NOT NULL,          -- mi az
    Description NVARCHAR(200) NULL,      -- ismertetőjel; lehet üres
    Line NVARCHAR(5) NOT NULL,           -- melyik járaton találták
    FoundOn DATE NOT NULL,               -- melyik napon találták
    IsReturned BIT NOT NULL              -- 1: már visszakapta a gazdája
);
GO

INSERT INTO Items (Name, Description, Line, FoundOn, IsReturned) VALUES
(N'Fekete esernyő', N'Fa nyél, egy küllője törött', N'5', '2026-11-02', 0),
(N'Gyerekkesztyű', N'Piros, csak a bal', N'12', '2026-11-03', 0),
(N'Kulcscsomó', N'Négy kulcs, sárkányos kulcstartó', N'7A', '2026-11-03', 1),
(N'Tornazsák', N'Benne 38-as tornacipő', N'12', '2026-11-05', 0),
(N'Hátizsák', N'Kék, a zsebében összehajtható esernyő', N'1', '2026-11-06', 0),
(N'Szemüveg', N'Piros keret, kemény tok', N'5', '2026-11-09', 1),
(N'Termosz', NULL, N'1', '2026-11-10', 0),
(N'Esernyő', N'Pöttyös, automata', N'5', '2026-11-12', 1),
(N'Bőrkesztyű', N'Fekete, női', N'2', '2026-11-13', 0),
(N'Furulya', N'Zöld tokban, kottával', N'12', '2026-11-16', 0),
(N'Sapka', N'Bojtos, szürke', N'7A', '2026-11-18', 0),
(N'Könyvtári könyv', N'Kitáblázott krimi, a 112. oldalnál jegy', N'1', '2026-11-19', 1),
(N'Kötött sál', N'Három méter hosszú', N'5', '2026-11-23', 0),
(N'Fülhallgató', N'Fehér tok, csak a jobb füles', N'2', '2026-11-24', 0),
(N'Uzsonnásdoboz', NULL, N'12', '2026-11-26', 0),
(N'Összecsukható esernyő', N'Bordó', N'7A', '2026-11-30', 0),
(N'Sakk-készlet', N'Hiányzik belőle egy világos huszár', N'5', '2026-12-01', 0),
(N'Plüssnyúl', N'Fél füle átvarrva, valaki nagyon várja', N'12', '2026-12-01', 0);
GO

SELECT COUNT(*) AS ItemCount FROM Items;   -- 18
GO
