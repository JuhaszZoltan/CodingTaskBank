-- Filmklub (FilmClub)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'FilmClub') IS NOT NULL
BEGIN
    ALTER DATABASE FilmClub SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FilmClub;
END
GO

CREATE DATABASE FilmClub;
GO

USE FilmClub;
GO

CREATE TABLE Films (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(80) NOT NULL,         -- a film címe
    ReleaseYear INT NOT NULL,            -- melyik évben készült
    LengthMinutes INT NOT NULL,          -- hossza percben
    IsScreened BIT NOT NULL              -- 1: a klub már levetítette
);

CREATE TABLE Members (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);

-- Egy sor: egy tag egy filmre szavazott.
CREATE TABLE Votes (
    FilmId INT NOT NULL REFERENCES Films(Id),
    MemberId INT NOT NULL REFERENCES Members(Id),
    VotedOn DATE NOT NULL,
    PRIMARY KEY (FilmId, MemberId)
);
GO

INSERT INTO Films (Title, ReleaseYear, LengthMinutes, IsScreened) VALUES
(N'A világítótorony macskája', 1987, 94, 0),
(N'Éjféli villamos', 2003, 118, 1),
(N'Hét perc Szegedig', 2014, 81, 0),
(N'Az utolsó mozigépész', 1996, 127, 0),
(N'Zöld eső', 2019, 102, 0),
(N'Nagyanyám rakétája', 2008, 88, 1),
(N'Csend a stúdióban', 1974, 109, 0),
(N'Hóember júliusban', 2021, 96, 0),
(N'A tizenharmadik szék', 1961, 74, 0);

INSERT INTO Members (Name) VALUES
(N'Barta Imola'), (N'Csonka Ábel'), (N'Deák Hanna'), (N'Erdős Vince'),
(N'Fodor Lilla'), (N'Gulyás Márk'), (N'Halmi Zoé');

INSERT INTO Votes (FilmId, MemberId, VotedOn) VALUES
(2, 1, '2026-09-14'), (2, 2, '2026-09-14'), (2, 3, '2026-09-15'), (2, 5, '2026-09-20'), (2, 6, '2026-09-21'),
(6, 1, '2026-10-12'), (6, 4, '2026-10-12'), (6, 7, '2026-10-13'),
(1, 1, '2026-11-16'), (1, 3, '2026-11-16'), (1, 7, '2026-11-18'),
(3, 1, '2026-11-16'), (3, 2, '2026-11-17'), (3, 4, '2026-11-17'), (3, 5, '2026-11-19'),
(4, 1, '2026-11-20'), (4, 6, '2026-11-20'),
(5, 2, '2026-11-23'), (5, 3, '2026-11-23'), (5, 4, '2026-11-24'), (5, 7, '2026-11-24'),
(8, 5, '2026-11-25');
GO

SELECT COUNT(*) AS VoteCount FROM Votes;   -- 22
GO
