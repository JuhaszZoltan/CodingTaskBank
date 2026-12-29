# Kékszalag vitorlásverseny

**Középhaladó feladat: 556 hajó eredménye egy balatoni vitorlásversenyen, célba nem ért hajókkal és százalékszámítással.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A Kékszalag Európa egyik legnagyobb tókerülő vitorlásversenye: a hajók megkerülik a Balatont. A leggyorsabbak fél nap alatt végeznek, mások két napig küzdenek, és sokan feladják. A befutók annyi pontot kapnak, ahányadikként beértek, a többiek mind 557-et.

## A forrásfájl

### MariaDB-ben

A [`blue-ribbon-regatta.mariadb.sql`](blue-ribbon-regatta.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `blue_ribbon_regatta` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`blue-ribbon-regatta.tsql.sql`](blue-ribbon-regatta.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `blue_ribbon_regatta` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `blue_ribbon_regatta.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`blue-ribbon-regatta.sqlite.sql`](blue-ribbon-regatta.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`classes`**: a hajóosztályok (36 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a hajóosztály neve |

**`clubs`**: a klubok (121 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a klub neve vagy rövidítése |

**`boats`**: a hajók és az eredményük (556 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a hajó neve |
| `class_id` | a hajóosztály azonosítója, idegen kulcs a `classes` táblára |
| `sail_number` | a vitorlaszám |
| `club_id` | a klub azonosítója, idegen kulcs a `clubs` táblára |
| `seconds` | a menetidő másodpercben, vagy `NULL`, ha a hajó nem ért célba |
| `points` | a pontszám, minél kevesebb, annál jobb |

A kormányosok nevét elhagytuk.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `ZZZ` nevű klub csak próbaadat, egyetlen hajó sem tartozik hozzá. Töröld! |
| 3. | Hány hajó indult, ebből hány ért célba, és mennyi volt az indulók átlagos pontszáma két tizedesjegyre kerekítve? |
| 4. | Melyik **öt hajó** ért be elsőként? A nevét, a klubját és a menetidejét írd ki másodpercben! |
| 5. | Mely hajók **nem értek célba** a `Regina` osztályból? A nevüket és a vitorlaszámukat írd ki, a hajó azonosítója szerint! |
| 6. | Mely klubok indítottak **legalább 15** hajót? A klub nevét és a hajók számát írd ki, a legtöbbel kezdve, azonos számnál a klub azonosítója szerint! |
| 7. | Az `Asso 99` osztály hajói mennyi idő alatt értek körbe? A hajó nevét és az időt írd ki **órában**, két tizedesjegyre kerekítve, a leggyorsabbal kezdve! A célba nem érők ne szerepeljenek. |
| 8. | **Hajóosztályonként** az indulók hány százaléka ért célba? Az osztályt, az indulók számát és a százalékot írd ki egy tizedesjegyre kerekítve! Csak a **legalább 15** hajót indító osztályok kellenek, a legjobb aránnyal kezdve. |
| \* | Szorgalmi: melyik hajó győzött az egyes **hajóosztályokban**? Az osztályt, a hajót és a pontszámot írd ki, a legkevesebb ponttal kezdve! Az első tíz sor elég. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| boats | finished | average_points |
|---:|---:|---:|
| 556 | 343 | 319.49 |

**4. feladat**

| boat | club | seconds |
|---|---|---:|
| RSM | OSC | 42132 |
| Raiffeisen Fifty-Fifty | HYC | 42266 |
| AUDAX Django | EGIS | 42699 |
| Ribstory | MEVE | 43045 |
| MKB-Prospex | Hajógyár SE | 43160 |

**5. feladat**

| boat | sail_number |
|---|---|
| Sunset | 769 |
| Hullámtáncos | 290 |
| Nymeria | 10306 |
| Szirákó | 746 |
| Alcone | 280 |
| Szindbád | 566 |
| Hosszúlépés | 754 |

**6. feladat**

| club | boats |
|---|---:|
| TVSK | 71 |
| AVIS SE | 27 |
| KVSE1 | 25 |
| BYC | 19 |
| FKVE | 17 |
| ASE | 16 |
| WIN-D SE | 16 |

**7. feladat**

| boat | hours |
|---|---:|
| 1 | 28.63 |
| Csimborasszó | 32.00 |
| Equilor | 33.24 |

**8. feladat**

| class | boats | finished_percent |
|---|---:|---:|
| Nyílt többtestű | 15 | 86.7 |
| Nautic 330 | 19 | 73.7 |
| Sudár Regatta | 17 | 70.6 |
| Dolphin | 15 | 66.7 |
| Yardstick I/1 csoport | 36 | 63.9 |
| Yardstick III/2 csoport | 15 | 60.0 |
| Yardstick I/2 csoport | 76 | 55.3 |
| Regina | 15 | 53.3 |
| Yardstick II. csoport | 97 | 48.5 |
| Yardstick III/1 csoport | 33 | 42.4 |

**Szorgalmi**

| class | boat | points |
|---|---|---:|
| Nyílt többtestű | RSM | 1 |
| Yardstick Open csoport | Principessa | 11 |
| Yardstick I/1 csoport | Lillafüred | 18 |
| Összevont cirkáló | Nemere II. | 19 |
| 8m OPEN | Fazék | 23 |
| Nau 370 Run | Sleepwalker | 24 |
| 70-es cirkáló | Anna | 27 |
| 11m One Design | Obsession | 30 |
| Melges 24 | Sputnik | 31 |
| Asso 99 | 1 | 35 |

> A `COUNT(*)` minden sort megszámol, a `COUNT(seconds)` csak azokat, amelyekben a `seconds` nem `NULL`.

## Forrás

A 2022. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_kozep/k_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók, a kormányosok nevét elhagytuk.
