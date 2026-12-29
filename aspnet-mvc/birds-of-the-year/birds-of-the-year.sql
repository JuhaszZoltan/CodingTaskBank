-- Az év madara (BirdsOfTheYear)
-- SQL Server (LocalDB) szkript. Az évek, a fajok és a természetvédelmi értékek valódiak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'BirdsOfTheYear') IS NOT NULL
BEGIN
    ALTER DATABASE BirdsOfTheYear SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BirdsOfTheYear;
END
GO

CREATE DATABASE BirdsOfTheYear;
GO

USE BirdsOfTheYear;
GO

CREATE TABLE Birds (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Year INT NOT NULL,                   -- melyik évben volt az év madara
    Name NVARCHAR(50) NOT NULL,
    LatinName NVARCHAR(50) NOT NULL,
    ProtectionValue INT NOT NULL,        -- természetvédelmi érték forintban
    IsStrictlyProtected BIT NOT NULL,    -- 1: fokozottan védett, 0: védett
    Description NVARCHAR(200) NOT NULL,
    CONSTRAINT UQ_Birds_Year UNIQUE (Year)
);
GO

INSERT INTO Birds (Year, Name, LatinName, ProtectionValue, IsStrictlyProtected, Description) VALUES
(2018, N'Vándorsólyom', N'Falco peregrinus', 500000, 1, N'Zuhanórepülésben a világ leggyorsabb madara.'),
(2013, N'Gyurgyalag', N'Merops apiaster', 100000, 1, N'Partfalba vájt üregben költ, méheket és más repülő rovarokat fog.'),
(2021, N'Cigánycsuk', N'Saxicola rubicola', 25000, 0, N'Magas kórók és bokrok csúcsáról lesi a rovarokat.'),
(2011, N'Széncinege', N'Parus major', 25000, 0, N'A téli madáretetők egyik leggyakoribb vendége.'),
(2025, N'Böjti réce', N'Spatula querquedula', 100000, 1, N'Afrikában telel, és a böjti szelek idején, kora tavasszal tér vissza.'),
(2016, N'Haris', N'Crex crex', 500000, 1, N'Nedves kaszálókon él; látni ritkán lehet, recsegő hangja árulja el.'),
(2023, N'Barkóscinege', N'Panurus biarmicus', 50000, 0, N'Nádasok lakója, a hím fekete bajszáról kapta a nevét.'),
(2012, N'Egerészölyv', N'Buteo buteo', 25000, 0, N'Gyakori ragadozó madarunk, főleg rágcsálókra vadászik.'),
(2020, N'Erdei fülesbagoly', N'Asio otus', 50000, 0, N'Telente csapatosan nappalozik, sokszor városi fákon.'),
(2026, N'Énekes rigó', N'Turdus philomelos', 25000, 0, N'A csigák házát egy kövön töri fel: ez a rigóüllő.'),
(2014, N'Túzok', N'Otis tarda', 1000000, 1, N'A puszták madara, a repülni tudó madarak egyik legnehezebbike.'),
(2017, N'Tengelic', N'Carduelis carduelis', 25000, 0, N'Színes énekesmadár, kedvence a bogáncs magja.'),
(2024, N'Kerecsensólyom', N'Falco cherrug', 1000000, 1, N'A hazai párok nagy része ma már műfészekben költ.'),
(2015, N'Búbosbanka', N'Upupa epops', 50000, 0, N'Bóbitájáról és hosszú, hajlott csőréről könnyű felismerni.'),
(2022, N'Zöld küllő', N'Picus viridis', 50000, 0, N'Harkályféle, de a hangyákért gyakran a földre is leszáll.'),
(2019, N'Gólyatöcs', N'Himantopus himantopus', 250000, 1, N'Hosszú, piros lábú partimadár, sekély vizekben keresi a táplálékát.');
GO
