-- Gitárosok és zenekarok: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'guitar_bands') IS NOT NULL
BEGIN
    ALTER DATABASE guitar_bands SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE guitar_bands;
END
GO
CREATE DATABASE guitar_bands COLLATE Hungarian_CI_AS;
GO
USE guitar_bands;
GO

CREATE TABLE bands (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL UNIQUE,
    founded_year INT NOT NULL,
    genre NVARCHAR(20) NOT NULL
);

CREATE TABLE guitarists (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL,
    nationality NVARCHAR(20) NULL,
    birth_year INT NOT NULL
);

INSERT INTO bands (name, founded_year, genre) VALUES
    (N'Esti Villamos', 1998, N'rock'),
    (N'Kóbor Macskák Klubja', 2004, N'blues'),
    (N'Zajszint', 2011, N'metal'),
    (N'Hetedik Emelet', 1995, N'rock'),
    (N'Lassú Víz Partot Mos', 2008, N'folk'),
    (N'Porcelán', 2015, N'pop'),
    (N'Rozsdás Húrok', 1989, N'blues'),
    (N'Szélcsend', 2019, N'folk'),
    (N'Északi Fény Zenekar', 2001, N'metal'),
    (N'Tranzit', 2013, N'rock');

INSERT INTO guitarists (name, nationality, birth_year) VALUES
    (N'Bodnár Ákos', N'magyar', 1974),
    (N'Kelemen Réka', N'magyar', 1988),
    (N'Tomáš Dvorský', N'cseh', 1979),
    (N'Vadas Miklós', N'magyar', 1966),
    (N'Lena Hofbauer', N'osztrák', 1990),
    (N'Orbán Csaba', NULL, 1971),
    (N'Marek Zielski', N'lengyel', 1985),
    (N'Sipos Noémi', N'magyar', 1993),
    (N'Ioana Munteanu', N'román', 1983),
    (N'Hegedűs Bálint', N'magyar', 1981),
    (N'Pavel Krajčí', N'szlovák', 1976),
    (N'Juhos Tamara', NULL, 1997),
    (N'Bíró Levente', N'magyar', 1969),
    (N'Franz Eder', N'osztrák', 1962);
