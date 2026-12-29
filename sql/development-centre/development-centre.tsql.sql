-- Fejlesztőközpont: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'development_centre') IS NOT NULL
BEGIN
    ALTER DATABASE development_centre SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE development_centre;
END
GO
CREATE DATABASE development_centre COLLATE Hungarian_CI_AS;
GO
USE development_centre;
GO

CREATE TABLE parents (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE children (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE,
    town NVARCHAR(30) NOT NULL,
    parent_id INT NOT NULL,
    CONSTRAINT fk_children_parent FOREIGN KEY (parent_id) REFERENCES parents (id)
);

CREATE TABLE specialists (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE,
    profession NVARCHAR(40) NOT NULL
);

CREATE TABLE topics (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(30) NOT NULL,
    description NVARCHAR(100) NOT NULL
);

CREATE TABLE sessions (
    id INT IDENTITY(1,1) PRIMARY KEY,
    specialist_id INT NOT NULL,
    child_id INT NOT NULL,
    topic_id INT NOT NULL,
    held_on DATE NOT NULL,
    start_hour INT NOT NULL,
    CONSTRAINT fk_sessions_specialist FOREIGN KEY (specialist_id) REFERENCES specialists (id),
    CONSTRAINT fk_sessions_child FOREIGN KEY (child_id) REFERENCES children (id),
    CONSTRAINT fk_sessions_topic FOREIGN KEY (topic_id) REFERENCES topics (id)
);

INSERT INTO parents (name) VALUES
    (N'Rozsda Mária'),
    (N'Nagy Marianna'),
    (N'Kiss László'),
    (N'Boldogh Andrea'),
    (N'Szőke Anita'),
    (N'Kovács Viktor'),
    (N'Horváth Bernadett'),
    (N'Fehér László');

INSERT INTO children (name, town, parent_id) VALUES
    (N'Horváth Mia', N'Budapest', 1),
    (N'Nagy Márk', N'Budapest', 2),
    (N'Kiss Barna', N'Pécel', 3),
    (N'Boldogh Anett', N'Érd', 4),
    (N'Major Anna', N'Vác', 5),
    (N'Kovács Mónika', N'Budapest', 6),
    (N'Kiss Bálint', N'Pécel', 3),
    (N'Kovács Máté', N'Budapest', 6),
    (N'Dénes Virág', N'Gödöllő', 7),
    (N'Fehér Tamás', N'Budapest', 8);

INSERT INTO specialists (name, profession) VALUES
    (N'Nagy Géza', N'tehetségfejlesztő'),
    (N'Szabó Szilvia', N'fejlesztőpedagógus'),
    (N'Vass Virág', N'tehetségfejlesztő'),
    (N'Horváth Béla', N'fejlesztőpedagógus'),
    (N'Szél Bálint', N'logopédus'),
    (N'Nagy Hajnalka', N'tehetségfejlesztő'),
    (N'Major Norbert', N'szaktanácsadó'),
    (N'Balogh Anita', N'gyógypedagógus');

INSERT INTO topics (name, description) VALUES
    (N'érvelés', N'Érvek, ellenérvek összegyűjtése'),
    (N'szervezés', N'Rendszerezési képesség fejlesztése'),
    (N'beszédtechnika', N'R hang gyakorlása'),
    (N'tehetségtanácsadás', N'Tehetségdiagnosztika'),
    (N'logika', N'Logikai készségfejlesztő feladatok'),
    (N'szervezés', N'Időbeosztás tervezése'),
    (N'érvelés', N'Vitakészség fejlesztés'),
    (N'programozás', N'Programozás bevezetés'),
    (N'programozás', N'Játékos programozást tanító oldalak'),
    (N'beszédtechnika', N'S és sz hangok gyakorlása');

INSERT INTO sessions (specialist_id, child_id, topic_id, held_on, start_hour) VALUES
    (1, 4, 1, '2022-12-01', 15),
    (2, 10, 2, '2022-12-01', 15),
    (2, 10, 2, '2022-12-01', 16),
    (1, 7, 1, '2022-12-01', 17),
    (5, 2, 3, '2022-12-02', 15),
    (2, 4, 2, '2022-12-02', 15),
    (7, 6, 4, '2022-12-02', 15),
    (1, 4, 1, '2022-12-02', 17),
    (6, 3, 5, '2022-12-05', 16),
    (3, 6, 5, '2022-12-05', 16),
    (7, 2, 4, '2022-12-05', 17),
    (2, 10, 6, '2022-12-05', 18),
    (6, 3, 5, '2022-12-06', 15),
    (1, 4, 7, '2022-12-06', 16),
    (7, 9, 8, '2022-12-06', 16),
    (2, 8, 6, '2022-12-06', 17),
    (3, 8, 5, '2022-12-07', 15),
    (6, 6, 5, '2022-12-07', 16),
    (3, 9, 5, '2022-12-07', 16),
    (1, 7, 1, '2022-12-07', 17),
    (6, 1, 5, '2022-12-08', 15),
    (3, 9, 5, '2022-12-08', 15),
    (1, 2, 7, '2022-12-08', 16),
    (6, 6, 8, '2022-12-08', 16),
    (6, 1, 8, '2022-12-09', 15),
    (3, 10, 5, '2022-12-12', 15),
    (6, 6, 9, '2022-12-12', 15),
    (3, 5, 5, '2022-12-12', 17),
    (5, 2, 10, '2022-12-12', 17),
    (6, 9, 8, '2022-12-12', 17);
