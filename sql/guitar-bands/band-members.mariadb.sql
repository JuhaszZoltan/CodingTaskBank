-- Gitárosok és zenekarok: a kapcsolótábla adatai
-- Előbb hozd létre a band_members táblát! Újrafuttatható: előbb kiüríti a táblát.

SET NAMES utf8mb4;
USE guitar_bands;

DELETE FROM band_members;

INSERT INTO band_members (band_id, guitarist_id, joined_year, left_year) VALUES
    (1, 1, 1998, NULL),
    (1, 4, 1998, 2006),
    (1, 2, 2007, NULL),
    (2, 4, 2006, NULL),
    (2, 13, 2004, 2012),
    (2, 14, 2009, 2014),
    (3, 7, 2011, NULL),
    (3, 3, 2011, 2017),
    (4, 6, 1995, NULL),
    (4, 1, 1995, 1998),
    (5, 9, 2008, NULL),
    (5, 10, 2010, NULL),
    (7, 13, 1989, 2003),
    (7, 14, 1989, 2008),
    (7, 4, 1991, 1997),
    (8, 8, 2019, NULL),
    (8, 10, 2020, 2023),
    (9, 3, 2001, 2010),
    (9, 11, 2001, NULL),
    (9, 7, 2005, 2010),
    (10, 2, 2013, 2018),
    (10, 11, 2014, 2016);
