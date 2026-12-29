-- Lakásfelújítás: a rooms tábla adatai
-- Előbb hozd létre a renovation adatbázist és benne a rooms táblát! Újrafuttatható: előbb kiüríti a táblát.

SET NAMES utf8mb4;
USE renovation;

DELETE FROM rooms;

INSERT INTO rooms (name, flooring, is_diagonal, length_m, width_m, price_per_m2, discount_percent) VALUES
    ('Nappali', 'szalagparketta', TRUE, 5.6, 4.2, 8990, 10),
    ('Háló', 'szalagparketta', FALSE, 4.1, 3.5, 8990, 10),
    ('Gyerekszoba', 'laminált padló', FALSE, 3.8, 3.2, 5490, 0),
    ('Vendégszoba', 'laminált padló', FALSE, 3.4, 2.9, 5490, 0),
    ('Konyha', 'greslap', TRUE, 3.6, 2.8, 7290, 15),
    ('Étkező', 'greslap', TRUE, 3.2, 2.8, 7290, 15),
    ('Fürdőszoba', 'greslap', FALSE, 2.7, 2.2, 9890, 5),
    ('Előszoba', 'greslap', FALSE, 4.5, 1.6, 6490, 0),
    ('Kamra', 'járólap', FALSE, 1.8, 1.2, 3990, 20),
    ('Erkély', 'járólap', FALSE, 4.2, 1.3, 3990, 20);
