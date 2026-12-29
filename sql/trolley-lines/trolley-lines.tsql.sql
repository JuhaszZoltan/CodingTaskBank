-- Trolihálózat: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'trolley_network') IS NOT NULL
BEGIN
    ALTER DATABASE trolley_network SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE trolley_network;
END
GO
CREATE DATABASE trolley_network COLLATE Hungarian_CI_AS;
GO
USE trolley_network;
GO

CREATE TABLE stops (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE,
    has_ticket_machine BIT NOT NULL,
    is_accessible BIT NOT NULL
);

CREATE TABLE trolley_lines (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(5) NOT NULL UNIQUE,
    first_departure TIME(0) NOT NULL,
    is_low_floor BIT NOT NULL
);

CREATE TABLE line_stops (
    line_id INT NOT NULL,
    position INT NOT NULL,
    stop_id INT NOT NULL,
    PRIMARY KEY (line_id, position),
    CONSTRAINT fk_line_stops_line FOREIGN KEY (line_id) REFERENCES trolley_lines (id),
    CONSTRAINT fk_line_stops_stop FOREIGN KEY (stop_id) REFERENCES stops (id)
);

INSERT INTO stops (name, has_ticket_machine, is_accessible) VALUES
    (N'Pályaudvar', 1, 1),
    (N'Városháza', 0, 1),
    (N'Széchenyi tér', 1, 1),
    (N'Malom utca', 0, 0),
    (N'Kórház', 1, 0),
    (N'Egyetem', 1, 1),
    (N'Piac tér', 1, 1),
    (N'Színház', 0, 1),
    (N'Ligetfürdő', 0, 1),
    (N'Szőlőhegy', 0, 0),
    (N'Hársfa tér', 0, 0),
    (N'Gyártelep', 0, 0),
    (N'Könyvtár', 0, 1),
    (N'Révész utca', 0, 0),
    (N'Sportcsarnok', 0, 0),
    (N'Vasöntő tér', 0, 0),
    (N'Botanikus kert', 0, 0),
    (N'Újtelep', 1, 1);

INSERT INTO trolley_lines (name, first_departure, is_low_floor) VALUES
    (N'T1', '05:10:00', 1),
    (N'T2', '04:35:00', 0),
    (N'T3', '04:50:00', 1),
    (N'T4', '05:25:00', 1),
    (N'T5', '04:20:00', 0),
    (N'T6', '06:00:00', 0);

INSERT INTO line_stops (line_id, position, stop_id) VALUES
    (1, 1, 1),
    (1, 2, 2),
    (1, 3, 3),
    (1, 4, 8),
    (1, 5, 6),
    (1, 6, 17),
    (1, 7, 18),
    (2, 1, 12),
    (2, 2, 16),
    (2, 3, 7),
    (2, 4, 3),
    (2, 5, 13),
    (2, 6, 5),
    (3, 1, 1),
    (3, 2, 7),
    (3, 3, 4),
    (3, 4, 14),
    (3, 5, 9),
    (4, 1, 18),
    (4, 2, 6),
    (4, 3, 13),
    (4, 4, 3),
    (4, 5, 2),
    (4, 6, 11),
    (4, 7, 10),
    (5, 1, 12),
    (5, 2, 15),
    (5, 3, 5),
    (5, 4, 6),
    (5, 5, 18),
    (6, 1, 5),
    (6, 2, 13),
    (6, 3, 3),
    (6, 4, 8),
    (6, 5, 7),
    (6, 6, 1);
