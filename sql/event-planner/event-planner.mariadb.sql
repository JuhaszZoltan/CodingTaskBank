-- Rendezvényszervező: MariaDB (MySQL-ben is fut)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS event_planner;
CREATE DATABASE event_planner
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;
USE event_planner;

CREATE TABLE venues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE event_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    company VARCHAR(50) NULL
);

CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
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
    ('Megrendelő telephelye'),
    ('Budapest'),
    ('Szeged'),
    ('Debrecen'),
    ('Pécs'),
    ('Balaton'),
    ('Velencei-tó'),
    ('Egyéb');

INSERT INTO event_types (name) VALUES
    ('szabadtéri'),
    ('beltéri'),
    ('online'),
    ('tréning'),
    ('céges rendezvény');

INSERT INTO contacts (name, company) VALUES
    ('Kiss Piroska', 'Paprika Paradicsom'),
    ('Nagy Béla', NULL),
    ('Vass Alajos', 'Vaskalapos Hulladékhasznosító'),
    ('Nagy Lilla', 'Szőke Ciklon Illatszergyár'),
    ('Major Anna', 'Organic Gyógyszergyár'),
    ('Balogh Béla', 'Nádpálca Oktatástechnikai Kereskedelem'),
    ('Szabó Krisztina', 'Kaqkk Kft.'),
    ('Hanta Balázs', 'Hanta Pályázatíró Kft.'),
    ('Mekk Elek', 'Talán Holnap Karbantartás');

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
