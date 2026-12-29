-- Gitárosok és zenekarok: SQLite
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS band_members;
DROP TABLE IF EXISTS guitarists;
DROP TABLE IF EXISTS bands;
PRAGMA foreign_keys = ON;

CREATE TABLE bands (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    founded_year INTEGER NOT NULL,
    genre TEXT NOT NULL
);

CREATE TABLE guitarists (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    nationality TEXT NULL,
    birth_year INTEGER NOT NULL
);

BEGIN TRANSACTION;

INSERT INTO bands (name, founded_year, genre) VALUES
    ('Esti Villamos', 1998, 'rock'),
    ('Kóbor Macskák Klubja', 2004, 'blues'),
    ('Zajszint', 2011, 'metal'),
    ('Hetedik Emelet', 1995, 'rock'),
    ('Lassú Víz Partot Mos', 2008, 'folk'),
    ('Porcelán', 2015, 'pop'),
    ('Rozsdás Húrok', 1989, 'blues'),
    ('Szélcsend', 2019, 'folk'),
    ('Északi Fény Zenekar', 2001, 'metal'),
    ('Tranzit', 2013, 'rock');

INSERT INTO guitarists (name, nationality, birth_year) VALUES
    ('Bodnár Ákos', 'magyar', 1974),
    ('Kelemen Réka', 'magyar', 1988),
    ('Tomáš Dvorský', 'cseh', 1979),
    ('Vadas Miklós', 'magyar', 1966),
    ('Lena Hofbauer', 'osztrák', 1990),
    ('Orbán Csaba', NULL, 1971),
    ('Marek Zielski', 'lengyel', 1985),
    ('Sipos Noémi', 'magyar', 1993),
    ('Ioana Munteanu', 'román', 1983),
    ('Hegedűs Bálint', 'magyar', 1981),
    ('Pavel Krajčí', 'szlovák', 1976),
    ('Juhos Tamara', NULL, 1997),
    ('Bíró Levente', 'magyar', 1969),
    ('Franz Eder', 'osztrák', 1962);

COMMIT;
