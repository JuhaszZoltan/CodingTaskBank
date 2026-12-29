-- Trolihálózat (kitalált város, kitalált járatok)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS trolley_network;
CREATE DATABASE trolley_network
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;
USE trolley_network;

CREATE TABLE stops (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    has_ticket_machine BOOLEAN NOT NULL DEFAULT FALSE,
    is_accessible BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE trolley_lines (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(5) NOT NULL UNIQUE,
    first_departure TIME NOT NULL,
    is_low_floor BOOLEAN NOT NULL
);

CREATE TABLE line_stops (
    line_id INT NOT NULL,
    position INT NOT NULL,
    stop_id INT NOT NULL,
    PRIMARY KEY (line_id, position),
    CONSTRAINT fk_line_stops_lines FOREIGN KEY (line_id) REFERENCES trolley_lines (id),
    CONSTRAINT fk_line_stops_stops FOREIGN KEY (stop_id) REFERENCES stops (id)
);

INSERT INTO stops (name, has_ticket_machine, is_accessible) VALUES
    ('Pályaudvar', TRUE, TRUE),
    ('Városháza', FALSE, TRUE),
    ('Széchenyi tér', TRUE, TRUE),
    ('Malom utca', FALSE, FALSE),
    ('Kórház', TRUE, FALSE),
    ('Egyetem', TRUE, TRUE),
    ('Piac tér', TRUE, TRUE),
    ('Színház', FALSE, TRUE),
    ('Ligetfürdő', FALSE, TRUE),
    ('Szőlőhegy', FALSE, FALSE),
    ('Hársfa tér', FALSE, FALSE),
    ('Gyártelep', FALSE, FALSE),
    ('Könyvtár', FALSE, TRUE),
    ('Révész utca', FALSE, FALSE),
    ('Sportcsarnok', FALSE, FALSE),
    ('Vasöntő tér', FALSE, FALSE),
    ('Botanikus kert', FALSE, FALSE),
    ('Újtelep', TRUE, TRUE);

INSERT INTO trolley_lines (name, first_departure, is_low_floor) VALUES
    ('T1', '05:10:00', TRUE),
    ('T2', '04:35:00', FALSE),
    ('T3', '04:50:00', TRUE),
    ('T4', '05:25:00', TRUE),
    ('T5', '04:20:00', FALSE),
    ('T6', '06:00:00', FALSE);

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
