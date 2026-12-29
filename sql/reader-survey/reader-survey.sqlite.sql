-- Olvasói szavazás: SQLite
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
PRAGMA foreign_keys = ON;

CREATE TABLE authors (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    birth_year INTEGER NOT NULL,
    death_year INTEGER NULL
);

CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author_id INTEGER NOT NULL,
    published_year INTEGER NOT NULL,
    translator TEXT NULL,
    votes INTEGER NOT NULL,
    CONSTRAINT fk_books_author FOREIGN KEY (author_id) REFERENCES authors (id)
);

BEGIN TRANSACTION;

INSERT INTO authors (name, birth_year, death_year) VALUES
    ('Mihail Bulgakov', 1891, 1940),
    ('Fekete István', 1900, 1970),
    ('Gárdonyi Géza', 1863, 1922),
    ('Jane Austen', 1775, 1817),
    ('Jókai Mór', 1825, 1904),
    ('A. A. Milne', 1882, 1956),
    ('Mikszáth Kálmán', 1847, 1910),
    ('Molnár Ferenc', 1878, 1952),
    ('Móricz Zsigmond', 1879, 1942),
    ('George Orwel', 1903, 1950),
    ('Antoine de Saint-Exupéry', 1900, 1944),
    ('Szabó Magda', 1917, 2007),
    ('J. R. R. Tolkien', 1892, 1973),
    ('Lev Tolsztoj', 1828, 1910);

INSERT INTO books (title, author_id, published_year, translator, votes) VALUES
    ('Egri csillagok', 3, 1901, NULL, 941),
    ('A Pál utcai fiúk', 8, 1907, NULL, 902),
    ('Abigél', 12, 1970, NULL, 874),
    ('Az arany ember', 5, 1872, NULL, 655),
    ('A kőszívű ember fiai', 5, 1869, NULL, 548),
    ('Tüskevár', 2, 1957, NULL, 713),
    ('Vuk', 2, 1965, NULL, 486),
    ('Légy jó mindhalálig', 9, 1920, NULL, 367),
    ('Szent Péter esernyője', 7, 1895, NULL, 421),
    ('Különös házasság', 7, 1900, NULL, 198),
    ('Für Elise', 12, 2002, NULL, 305),
    ('Micimackó', 6, 1926, 'Karinthy Frigyes', 816),
    ('A babó', 13, 1937, 'Szobotka Tibor', 768),
    ('A kis herceg', 11, 1943, 'Rónay György', 889),
    ('Háború és béke', 14, 1869, 'Makai Imre', 344),
    ('Anna Karenina', 14, 1877, 'Németh László', 392),
    ('Büszkeség és balítélet', 4, 1813, 'Szenczi Miklós', 731),
    ('1984', 10, 1949, 'Szíjgyártó László', 697),
    ('Állatfarm', 10, 1945, 'Szíjgyártó László', 459),
    ('A Mester és Margarita', 1, 1967, 'Szőllősy Klára', 612);

COMMIT;
