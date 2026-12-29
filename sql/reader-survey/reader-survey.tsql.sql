-- Olvasói szavazás: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'reader_survey') IS NOT NULL
BEGIN
    ALTER DATABASE reader_survey SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE reader_survey;
END
GO
CREATE DATABASE reader_survey COLLATE Hungarian_CI_AS;
GO
USE reader_survey;
GO

CREATE TABLE authors (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(60) NOT NULL UNIQUE,
    birth_year INT NOT NULL,
    death_year INT NULL
);

CREATE TABLE books (
    id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(80) NOT NULL,
    author_id INT NOT NULL,
    published_year INT NOT NULL,
    translator NVARCHAR(60) NULL,
    votes INT NOT NULL,
    CONSTRAINT fk_books_author FOREIGN KEY (author_id) REFERENCES authors (id)
);

INSERT INTO authors (name, birth_year, death_year) VALUES
    (N'Mihail Bulgakov', 1891, 1940),
    (N'Fekete István', 1900, 1970),
    (N'Gárdonyi Géza', 1863, 1922),
    (N'Jane Austen', 1775, 1817),
    (N'Jókai Mór', 1825, 1904),
    (N'A. A. Milne', 1882, 1956),
    (N'Mikszáth Kálmán', 1847, 1910),
    (N'Molnár Ferenc', 1878, 1952),
    (N'Móricz Zsigmond', 1879, 1942),
    (N'George Orwel', 1903, 1950),
    (N'Antoine de Saint-Exupéry', 1900, 1944),
    (N'Szabó Magda', 1917, 2007),
    (N'J. R. R. Tolkien', 1892, 1973),
    (N'Lev Tolsztoj', 1828, 1910);

INSERT INTO books (title, author_id, published_year, translator, votes) VALUES
    (N'Egri csillagok', 3, 1901, NULL, 941),
    (N'A Pál utcai fiúk', 8, 1907, NULL, 902),
    (N'Abigél', 12, 1970, NULL, 874),
    (N'Az arany ember', 5, 1872, NULL, 655),
    (N'A kőszívű ember fiai', 5, 1869, NULL, 548),
    (N'Tüskevár', 2, 1957, NULL, 713),
    (N'Vuk', 2, 1965, NULL, 486),
    (N'Légy jó mindhalálig', 9, 1920, NULL, 367),
    (N'Szent Péter esernyője', 7, 1895, NULL, 421),
    (N'Különös házasság', 7, 1900, NULL, 198),
    (N'Für Elise', 12, 2002, NULL, 305),
    (N'Micimackó', 6, 1926, N'Karinthy Frigyes', 816),
    (N'A babó', 13, 1937, N'Szobotka Tibor', 768),
    (N'A kis herceg', 11, 1943, N'Rónay György', 889),
    (N'Háború és béke', 14, 1869, N'Makai Imre', 344),
    (N'Anna Karenina', 14, 1877, N'Németh László', 392),
    (N'Büszkeség és balítélet', 4, 1813, N'Szenczi Miklós', 731),
    (N'1984', 10, 1949, N'Szíjgyártó László', 697),
    (N'Állatfarm', 10, 1945, N'Szíjgyártó László', 459),
    (N'A Mester és Margarita', 1, 1967, N'Szőllősy Klára', 612);
