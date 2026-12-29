-- Kockaverseny: SQLite
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS solves;
DROP TABLE IF EXISTS results;
DROP TABLE IF EXISTS competitors;
DROP TABLE IF EXISTS countries;
PRAGMA foreign_keys = ON;

CREATE TABLE countries (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE competitors (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    country_id INTEGER NOT NULL,
    birth_year INTEGER NOT NULL,
    CONSTRAINT fk_competitors_country FOREIGN KEY (country_id) REFERENCES countries (id)
);

CREATE TABLE results (
    competitor_id INTEGER NOT NULL,
    time1 REAL NULL,
    time2 REAL NULL,
    time3 REAL NULL,
    time4 REAL NULL,
    time5 REAL NULL,
    PRIMARY KEY (competitor_id),
    CONSTRAINT fk_results_competitor FOREIGN KEY (competitor_id) REFERENCES competitors (id)
);

BEGIN TRANSACTION;

INSERT INTO countries (name) VALUES
    ('Magyarország'),
    ('Ausztria'),
    ('Szlovákia'),
    ('Lengyelország'),
    ('Horvátország');

INSERT INTO competitors (name, country_id, birth_year) VALUES
    ('Szalai Botond', 1, 2009),
    ('Theresa Gruber', 2, 2007),
    ('Kertész Lili', 1, 2011),
    ('Jakub Nowicki', 4, 2006),
    ('Martin Hudák', 3, 2008),
    ('Ivana Babić', 5, 2010),
    ('Somogyi Dániel', 1, 2005),
    ('Lukas Reiter', 2, 2009),
    ('Zofia Malek', 4, 2012),
    ('Petra Sloboda', 3, 2007),
    ('Marko Perić', 5, 2004),
    ('Tóth Hanna', 1, 2010);

INSERT INTO results (competitor_id, time1, time2, time3, time4, time5) VALUES
    (1, 10.62, 9.25, 9.00, 10.69, 8.63),
    (2, 11.28, 11.52, 11.67, 10.32, 11.73),
    (3, 13.55, 14.57, NULL, 12.18, 14.88),
    (4, 8.10, 9.96, 9.07, 10.02, 8.13),
    (5, 11.73, NULL, 11.05, 13.06, 12.35),
    (6, NULL, 14.59, 14.56, NULL, 14.23),
    (7, 9.68, 10.72, 10.37, 11.14, 9.32),
    (8, 15.13, 15.55, 14.85, 14.86, 15.16),
    (9, 15.18, NULL, NULL, 16.24, NULL),
    (10, 10.73, 12.77, 12.06, 10.81, 11.79),
    (11, 10.85, 10.20, 8.95, NULL, 11.32),
    (12, 11.56, 13.85, 14.22, 13.58, 14.14);

COMMIT;
