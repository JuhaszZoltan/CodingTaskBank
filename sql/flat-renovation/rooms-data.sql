-- Lakásfelújítás: a rooms tábla adatai
-- Előbb hozd létre a renovation adatbázist és benne a rooms táblát!

SET NAMES utf8mb4;
USE renovation;

INSERT INTO rooms (name, flooring, is_diagonal, length_m, width_m, price_per_m2, discount_percent) VALUES
    ('Nappali', 'szalagparketta', TRUE, 5.60, 4.20, 8990, 10),
    ('Háló', 'szalagparketta', FALSE, 4.10, 3.50, 8990, 10),
    ('Gyerekszoba', 'laminált padló', FALSE, 3.80, 3.20, 5490, 0),
    ('Vendégszoba', 'laminált padló', FALSE, 3.40, 2.90, 5490, 0),
    ('Konyha', 'greslap', TRUE, 3.60, 2.80, 7290, 15),
    ('Étkező', 'greslap', TRUE, 3.20, 2.80, 7290, 15),
    ('Fürdőszoba', 'greslap', FALSE, 2.70, 2.20, 9890, 5),
    ('Előszoba', 'greslap', FALSE, 4.50, 1.60, 6490, 0),
    ('Kamra', 'járólap', FALSE, 1.80, 1.20, 3990, 20),
    ('Erkély', 'járólap', FALSE, 4.20, 1.30, 3990, 20);
