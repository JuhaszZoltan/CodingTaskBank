-- Lakásfelújítás: a rooms tábla adatai
-- Előbb hozd létre a renovation adatbázist és benne a rooms táblát! Újrafuttatható: előbb kiüríti a táblát.

PRAGMA foreign_keys = ON;

DELETE FROM rooms;

INSERT INTO rooms (name, flooring, is_diagonal, length_m, width_m, price_per_m2, discount_percent) VALUES
    ('Nappali', 'szalagparketta', 1, 5.6, 4.2, 8990, 10),
    ('Háló', 'szalagparketta', 0, 4.1, 3.5, 8990, 10),
    ('Gyerekszoba', 'laminált padló', 0, 3.8, 3.2, 5490, 0),
    ('Vendégszoba', 'laminált padló', 0, 3.4, 2.9, 5490, 0),
    ('Konyha', 'greslap', 1, 3.6, 2.8, 7290, 15),
    ('Étkező', 'greslap', 1, 3.2, 2.8, 7290, 15),
    ('Fürdőszoba', 'greslap', 0, 2.7, 2.2, 9890, 5),
    ('Előszoba', 'greslap', 0, 4.5, 1.6, 6490, 0),
    ('Kamra', 'járólap', 0, 1.8, 1.2, 3990, 20),
    ('Erkély', 'járólap', 0, 4.2, 1.3, 3990, 20);
