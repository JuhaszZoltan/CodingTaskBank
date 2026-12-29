-- Rendezvényszervező: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'event_planner') IS NOT NULL
BEGIN
    ALTER DATABASE event_planner SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE event_planner;
END
GO
CREATE DATABASE event_planner COLLATE Hungarian_CI_AS;
GO
USE event_planner;
GO

CREATE TABLE venues (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE event_types (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE contacts (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(40) NOT NULL UNIQUE,
    company NVARCHAR(50) NULL
);

CREATE TABLE events (
    id INT IDENTITY(1,1) PRIMARY KEY,
    contact_id INT NOT NULL,
    type_id INT NOT NULL,
    venue_id INT NOT NULL,
    starts_on DATE NOT NULL,
    days INT NOT NULL,
    people INT NOT NULL,
    CONSTRAINT fk_events_contact FOREIGN KEY (contact_id) REFERENCES contacts (id),
    CONSTRAINT fk_events_type FOREIGN KEY (type_id) REFERENCES event_types (id),
    CONSTRAINT fk_events_venue FOREIGN KEY (venue_id) REFERENCES venues (id)
);

INSERT INTO venues (name) VALUES
    (N'Megrendelő telephelye'),
    (N'Budapest'),
    (N'Szeged'),
    (N'Debrecen'),
    (N'Pécs'),
    (N'Balaton'),
    (N'Velencei-tó'),
    (N'Egyéb');

INSERT INTO event_types (name) VALUES
    (N'szabadtéri'),
    (N'beltéri'),
    (N'online'),
    (N'tréning'),
    (N'céges rendezvény');

INSERT INTO contacts (name, company) VALUES
    (N'Kiss Piroska', N'Paprika Paradicsom'),
    (N'Nagy Béla', NULL),
    (N'Vass Alajos', N'Vaskalapos Hulladékhasznosító'),
    (N'Nagy Lilla', N'Szőke Ciklon Illatszergyár'),
    (N'Major Anna', N'Organic Gyógyszergyár'),
    (N'Balogh Béla', N'Nádpálca Oktatástechnikai Kereskedelem'),
    (N'Szabó Krisztina', N'Kaqkk Kft.'),
    (N'Hanta Balázs', N'Hanta Pályázatíró Kft.'),
    (N'Mekk Elek', N'Talán Holnap Karbantartás');

INSERT INTO events (contact_id, type_id, venue_id, starts_on, days, people) VALUES
    (5, 4, 3, '2023-12-01', 3, 100),
    (3, 5, 1, '2023-12-01', 1, 120),
    (1, 5, 1, '2023-12-06', 1, 40),
    (7, 4, 3, '2023-12-07', 3, 20),
    (4, 2, 2, '2023-12-08', 1, 70),
    (6, 3, 1, '2023-12-09', 1, 30),
    (8, 4, 4, '2023-12-11', 3, 10),
    (9, 2, 1, '2023-12-12', 1, 30),
    (2, 4, 5, '2023-12-13', 5, 30),
    (5, 5, 2, '2023-12-14', 1, 230),
    (7, 5, 1, '2023-12-15', 1, 65),
    (8, 5, 2, '2023-12-15', 1, 40);
