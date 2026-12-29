-- Fejlesztőközpont: MariaDB (MySQL-ben is fut)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS development_centre;
CREATE DATABASE development_centre
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;
USE development_centre;

CREATE TABLE parents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE children (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    town VARCHAR(30) NOT NULL,
    parent_id INT NOT NULL,
    CONSTRAINT fk_children_parent FOREIGN KEY (parent_id) REFERENCES parents (id)
);

CREATE TABLE specialists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40) NOT NULL UNIQUE,
    profession VARCHAR(40) NOT NULL
);

CREATE TABLE topics (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    description VARCHAR(100) NOT NULL
);

CREATE TABLE sessions (
    id INT AUTO_INCREMENT PRIMARY KEY,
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
    ('Rozsda Mária'),
    ('Nagy Marianna'),
    ('Kiss László'),
    ('Boldogh Andrea'),
    ('Szőke Anita'),
    ('Kovács Viktor'),
    ('Horváth Bernadett'),
    ('Fehér László');

INSERT INTO children (name, town, parent_id) VALUES
    ('Horváth Mia', 'Budapest', 1),
    ('Nagy Márk', 'Budapest', 2),
    ('Kiss Barna', 'Pécel', 3),
    ('Boldogh Anett', 'Érd', 4),
    ('Major Anna', 'Vác', 5),
    ('Kovács Mónika', 'Budapest', 6),
    ('Kiss Bálint', 'Pécel', 3),
    ('Kovács Máté', 'Budapest', 6),
    ('Dénes Virág', 'Gödöllő', 7),
    ('Fehér Tamás', 'Budapest', 8);

INSERT INTO specialists (name, profession) VALUES
    ('Nagy Géza', 'tehetségfejlesztő'),
    ('Szabó Szilvia', 'fejlesztőpedagógus'),
    ('Vass Virág', 'tehetségfejlesztő'),
    ('Horváth Béla', 'fejlesztőpedagógus'),
    ('Szél Bálint', 'logopédus'),
    ('Nagy Hajnalka', 'tehetségfejlesztő'),
    ('Major Norbert', 'szaktanácsadó'),
    ('Balogh Anita', 'gyógypedagógus');

INSERT INTO topics (name, description) VALUES
    ('érvelés', 'Érvek, ellenérvek összegyűjtése'),
    ('szervezés', 'Rendszerezési képesség fejlesztése'),
    ('beszédtechnika', 'R hang gyakorlása'),
    ('tehetségtanácsadás', 'Tehetségdiagnosztika'),
    ('logika', 'Logikai készségfejlesztő feladatok'),
    ('szervezés', 'Időbeosztás tervezése'),
    ('érvelés', 'Vitakészség fejlesztés'),
    ('programozás', 'Programozás bevezetés'),
    ('programozás', 'Játékos programozást tanító oldalak'),
    ('beszédtechnika', 'S és sz hangok gyakorlása');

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
