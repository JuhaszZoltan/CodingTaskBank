-- Mérőóra-napló (MeterLog)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'MeterLog') IS NOT NULL
BEGIN
    ALTER DATABASE MeterLog SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MeterLog;
END
GO

CREATE DATABASE MeterLog;
GO

USE MeterLog;
GO

CREATE TABLE Meters (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(40) NOT NULL CONSTRAINT UQ_Meters_Name UNIQUE,   -- az óra neve
    Unit NVARCHAR(5) NOT NULL            -- mértékegység: kWh vagy m³
);

CREATE TABLE Readings (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MeterId INT NOT NULL REFERENCES Meters(Id),
    ReadOn DATE NOT NULL,                -- melyik napon olvasták le
    Value INT NOT NULL,                  -- az óra állása
    CONSTRAINT UQ_Readings_MeterId_ReadOn UNIQUE (MeterId, ReadOn)   -- naponta egy leolvasás
);
GO

INSERT INTO Meters (Name, Unit) VALUES
(N'Villanyóra', N'kWh'),
(N'Gázóra', N'm³'),
(N'Vízóra', N'm³'),
(N'Kerti csap', N'm³'),
(N'Napelem', N'kWh');

INSERT INTO Readings (MeterId, ReadOn, Value) VALUES
(1, '2026-07-01', 18240),
(1, '2026-08-01', 18457),
(1, '2026-09-01', 18691),
(1, '2026-10-01', 18868),
(1, '2026-11-02', 19092),
(1, '2026-12-01', 19353),
(2, '2026-07-01', 7315),
(2, '2026-09-01', 7329),
(2, '2026-10-01', 7341),
(2, '2026-11-02', 7437),
(2, '2026-12-01', 7603),
-- a vízórát nem sorrendben írták be
(3, '2026-10-01', 902),
(3, '2026-07-01', 861),
(3, '2026-08-01', 878),
(3, '2026-12-01', 921),
(5, '2026-12-01', 2140);
GO

SELECT COUNT(*) AS ReadingCount FROM Readings;   -- 16
GO
