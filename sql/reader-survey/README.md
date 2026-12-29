# Olvasói szavazás

**Alapvizsga-szintű feladat: két összekapcsolt tábla módosítása és lekérdezése, hiányzó értékekkel, `JOIN`-nal és csoportosítással.** Ajánlott idő: 60 perc.

Egy könyvesbolt megkérdezte az olvasóit, melyik a kedvenc regényük. A szavazás lezárult, az adatok egy kétablás adatbázisba kerültek. Nézd meg, mit szeretnek az olvasók!

## A forrásfájl

A [`reader-survey.sql`](reader-survey.sql) `UTF-8` kódolású szkript. Létrehozza a `reader_survey` adatbázist, benne a két táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

**`authors`**: a szerzők

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szerző neve |
| `birth_year` | a születés éve |
| `death_year` | a halálozás éve |

**`books`**: a könyvek

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `title` | a könyv magyar címe |
| `author_id` | a szerző azonosítója, idegen kulcs az `authors` táblára |
| `published_year` | a mű első megjelenésének éve az eredeti nyelven |
| `translator` | a magyar fordító; **`NULL`, ha a könyv eredetileg is magyarul íródott** |
| `votes` | a kapott szavazatok száma |

A szerzők és a könyvek valódiak, a szavazatok kitaláltak. Ahol a folytatásos közlés és a könyv éve eltér, a kettő közül az egyik szerepel.

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 4. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a szkriptet, és ellenőrizd, hogy 14 szerző és 20 könyv van az adatbázisban! |
| 2. | Az egyik szerző neve hibás: `George Orwel` szerepel `George Orwell` helyett. Javítsd ki! |
| 3. | Egy könyv kimaradt: *Rokonok*, Móricz Zsigmond regénye, 1932-ben jelent meg, 214 szavazatot kapott. Vedd fel a `books` táblába! |
| 4. | Mely könyvek íródtak eredetileg magyarul? A címüket és a megjelenésük évét írd ki, a legrégebbivel kezdve! |
| 5. | Hány **különböző** fordító szerepel az adatbázisban? |
| 6. | Melyik öt könyv kapta a legtöbb szavazatot? A könyv címét, a szerzőjét és a szavazatok számát írd ki! |
| 7. | Mely szerzők nem érték meg az 50. évüket? A nevüket és az életkorukat írd ki, életkor szerint növekvő, azonos életkornál név szerinti sorrendben! Az életkort elég a két évszám különbségével számolni. |
| 8. | Melyik könyv jelent meg a szerzője **halála után**? Írd ki a szerzőt, a címet, és hogy hány évvel később jelent meg! |
| 9. | **Szerzőnként** hány könyv van a listán, és összesen hány szavazatot kaptak? Csak a legalább két könyvvel szereplő szerzők érdekesek, a legtöbb szavazattal kezdve! |
| \* | Szorgalmi: mely **fordított** könyvek kaptak több szavazatot, mint az összes könyv átlaga? |

## Minta a kimenethez

**4. feladat** (az első öt sor a 12-ből)

| title | published_year |
|---|---:|
| A kőszívű ember fiai | 1869 |
| Az arany ember | 1872 |
| Szent Péter esernyője | 1895 |
| Különös házasság | 1900 |
| Egri csillagok | 1901 |

**5. feladat**

| translators |
|---:|
| 8 |

**6. feladat**

| title | author | votes |
|---|---|---:|
| Egri csillagok | Gárdonyi Géza | 941 |
| A Pál utcai fiúk | Molnár Ferenc | 902 |
| A kis herceg | Antoine de Saint-Exupéry | 889 |
| Abigél | Szabó Magda | 874 |
| Micimackó | A. A. Milne | 816 |

**7. feladat**

| name | age |
|---|---:|
| Jane Austen | 42 |
| Antoine de Saint-Exupéry | 44 |
| George Orwell | 47 |
| Mihail Bulgakov | 49 |

**8. feladat**

| author | title | years_after |
|---|---|---:|
| Mihail Bulgakov | A Mester és Margarita | 27 |

**9. feladat**

| author | books | total_votes |
|---|---:|---:|
| Jókai Mór | 2 | 1203 |
| Fekete István | 2 | 1199 |
| Szabó Magda | 2 | 1179 |
| George Orwell | 2 | 1156 |
| Lev Tolsztoj | 2 | 736 |
| Mikszáth Kálmán | 2 | 619 |
| Móricz Zsigmond | 2 | 581 |

**Szorgalmi** (az első három sor a 6-ból)

| title | votes |
|---|---:|
| A kis herceg | 889 |
| Micimackó | 816 |
| A babó | 768 |

> Ha a 4. feladatban egyetlen sort sem kapsz, nézd meg, hogyan vizsgálod a hiányzó értéket: a `NULL` semmivel sem egyenlő, saját magával sem.

## Forrás

Az ötlet a 2019. októberi középszintű informatika ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_kozep/k_infoism_19okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
