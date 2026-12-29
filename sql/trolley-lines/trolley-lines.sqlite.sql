-- Trolihálózat: SQLite
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS line_stops;
DROP TABLE IF EXISTS trolley_lines;
DROP TABLE IF EXISTS stops;
PRAGMA foreign_keys = ON;

CREATE TABLE stops (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    has_ticket_machine INTEGER NOT NULL,
    is_accessible INTEGER NOT NULL
);

CREATE TABLE trolley_lines (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    first_departure TEXT NOT NULL,
    is_low_floor INTEGER NOT NULL
);

CREATE TABLE line_stops (
    line_id INTEGER NOT NULL,
    position INTEGER NOT NULL,
    stop_id INTEGER NOT NULL,
    PRIMARY KEY (line_id, position),
    CONSTRAINT fk_line_stops_line FOREIGN KEY (line_id) REFERENCES trolley_lines (id),
    CONSTRAINT fk_line_stops_stop FOREIGN KEY (stop_id) REFERENCES stops (id)
);

BEGIN TRANSACTION;

INSERT INTO stops (name, has_ticket_machine, is_accessible) VALUES
    ('Pályaudvar', 1, 1),
    ('Városháza', 0, 1),
    ('Széchenyi tér', 1, 1),
    ('Malom utca', 0, 0),
    ('Kórház', 1, 0),
    ('Egyetem', 1, 1),
    ('Piac tér', 1, 1),
    ('Színház', 0, 1),
    ('Ligetfürdő', 0, 1),
    ('Szőlőhegy', 0, 0),
    ('Hársfa tér', 0, 0),
    ('Gyártelep', 0, 0),
    ('Könyvtár', 0, 1),
    ('Révész utca', 0, 0),
    ('Sportcsarnok', 0, 0),
    ('Vasöntő tér', 0, 0),
    ('Botanikus kert', 0, 0),
    ('Újtelep', 1, 1);

INSERT INTO trolley_lines (name, first_departure, is_low_floor) VALUES
    ('T1', '05:10:00', 1),
    ('T2', '04:35:00', 0),
    ('T3', '04:50:00', 1),
    ('T4', '05:25:00', 1),
    ('T5', '04:20:00', 0),
    ('T6', '06:00:00', 0);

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

COMMIT;
