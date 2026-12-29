-- Gitárosok és zenekarok (kitalált adatok)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza. A kapcsolótáblát is törli.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS guitar_bands;
CREATE DATABASE guitar_bands
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;
USE guitar_bands;

CREATE TABLE bands (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    founded_year INT NOT NULL,
    genre VARCHAR(20) NOT NULL
);

CREATE TABLE guitarists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    nationality VARCHAR(20) NULL,
    birth_year INT NOT NULL
);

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
