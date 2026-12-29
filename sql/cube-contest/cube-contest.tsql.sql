-- Kockaverseny: T-SQL (SQL Server, LocalDB)
-- Újrafuttatható: mindig a kiinduló állapotot állítja vissza.

USE master;
GO
IF DB_ID(N'cube_contest') IS NOT NULL
BEGIN
    ALTER DATABASE cube_contest SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE cube_contest;
END
GO
CREATE DATABASE cube_contest COLLATE Hungarian_CI_AS;
GO
USE cube_contest;
GO

CREATE TABLE countries (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE competitors (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL,
    country_id INT NOT NULL,
    birth_year INT NOT NULL,
    CONSTRAINT fk_competitors_country FOREIGN KEY (country_id) REFERENCES countries (id)
);

CREATE TABLE results (
    competitor_id INT NOT NULL,
    time1 DECIMAL(5, 2) NULL,
    time2 DECIMAL(5, 2) NULL,
    time3 DECIMAL(5, 2) NULL,
    time4 DECIMAL(5, 2) NULL,
    time5 DECIMAL(5, 2) NULL,
    PRIMARY KEY (competitor_id),
    CONSTRAINT fk_results_competitor FOREIGN KEY (competitor_id) REFERENCES competitors (id)
);

INSERT INTO countries (name) VALUES
    (N'Magyarország'),
    (N'Ausztria'),
    (N'Szlovákia'),
    (N'Lengyelország'),
    (N'Horvátország');

INSERT INTO competitors (name, country_id, birth_year) VALUES
    (N'Szalai Botond', 1, 2009),
    (N'Theresa Gruber', 2, 2007),
    (N'Kertész Lili', 1, 2011),
    (N'Jakub Nowicki', 4, 2006),
    (N'Martin Hudák', 3, 2008),
    (N'Ivana Babić', 5, 2010),
    (N'Somogyi Dániel', 1, 2005),
    (N'Lukas Reiter', 2, 2009),
    (N'Zofia Malek', 4, 2012),
    (N'Petra Sloboda', 3, 2007),
    (N'Marko Perić', 5, 2004),
    (N'Tóth Hanna', 1, 2010);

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
