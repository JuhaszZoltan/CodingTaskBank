-- Könyvtárkereső (LibraryFinder)
-- SQL Server (LocalDB) szkript. A települések és a könyvtárak kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'LibraryFinder') IS NOT NULL
BEGIN
    ALTER DATABASE LibraryFinder SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LibraryFinder;
END
GO

CREATE DATABASE LibraryFinder;
GO

USE LibraryFinder;
GO

CREATE TABLE Towns (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    CONSTRAINT UQ_Towns_Name UNIQUE (Name)
);

CREATE TABLE Libraries (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    TownId INT NOT NULL,
    Address NVARCHAR(100) NOT NULL,      -- utca, házszám
    IsOpenOnSaturday BIT NOT NULL,       -- 1: szombaton is nyitva van
    CONSTRAINT FK_Libraries_Towns FOREIGN KEY (TownId) REFERENCES Towns(Id)
);
GO

INSERT INTO Towns (Name) VALUES
(N'Tölgyesháza'),
(N'Csillagkút'),
(N'Zúgópatak'),
(N'Almásvár'),
(N'Szélmalomfalva'),
(N'Nádasrév');

INSERT INTO Libraries (Name, TownId, Address, IsOpenOnSaturday) VALUES
(N'Vármúzeum Szakkönyvtára', 4, N'Vár út 1.', 0),
(N'Csillagszem Gyermekkönyvtár', 2, N'Iskola utca 12.', 1),
(N'Erdészeti Szakkönyvtár', 1, N'Fenyves sor 40.', 0),
(N'Almásvári Városi Könyvtár', 4, N'Fő tér 2.', 1),
(N'Művelődési Ház Könyvtára', 5, N'Malom utca 7.', 0),
(N'Zenei Könyvtár', 4, N'Dallam köz 3.', 0),
(N'Tölgyesházi Városi Könyvtár', 1, N'Piac tér 5.', 1),
(N'Nádasrévi Községi Könyvtár', 6, N'Kikötő utca 9.', 1),
(N'Meseház Gyermekkönyvtár', 4, N'Óvoda utca 6.', 1),
(N'Gimnáziumi Könyvtár', 2, N'Diák utca 1.', 0),
(N'Állomási Fiókkönyvtár', 1, N'Vasút sor 14.', 0),
(N'Kertvárosi Fiókkönyvtár', 4, N'Rózsa utca 18.', 0),
(N'Halászati Szakkönyvtár', 6, N'Gát utca 22.', 0),
(N'Csillagkúti Városi Könyvtár', 2, N'Kút tér 3.', 1);
GO
