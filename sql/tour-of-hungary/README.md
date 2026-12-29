# Tour de Hongrie 2020

**Középhaladó feladat: egy kerékpárverseny szakaszeredményei, idő típusú oszloppal, összesített idővel és a kiesettekkel.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A Tour de Hongrie a legnagyobb magyarországi országúti kerékpárverseny. 2020-ban húsz csapat indult, és egy magyar versenyző, Valter Attila győzött. Az adatbázisban az első négy szakasz ideje szerepel. A mezőny gyakran egyszerre ér célba, ezért sokan kaptak azonos időt.

## A forrásfájl

### MariaDB-ben

A [`tour-of-hungary.mariadb.sql`](tour-of-hungary.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `tour_of_hungary` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`tour-of-hungary.tsql.sql`](tour-of-hungary.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `tour_of_hungary` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `tour_of_hungary.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`tour-of-hungary.sqlite.sql`](tour-of-hungary.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`teams`**: a csapatok (21 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a csapat neve |

**`riders`**: a versenyzők (119 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a versenyző neve |
| `team_id` | a csapat azonosítója, idegen kulcs a `teams` táblára |
| `country` | az ország hárombetűs kódja, például `HUN` |

**`stage_results`**: a szakaszok időeredményei; aki kiesett, annak a többi szakaszhoz nincs sora (447 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `rider_id` | a versenyző azonosítója, idegen kulcs a `riders` táblára |
| `stage` | a szakasz sorszáma, 1-től 4-ig |
| `finish_time` | a szakasz megtételéhez szükséges idő (óra, perc, másodperc) |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `teams` táblában van egy csapat, amelynek **egyetlen versenyzője sincs**. Keresd meg, és töröld! |
| 3. | Kik a **magyar** versenyzők? A nevüket és a csapatukat írd ki, a versenyző azonosítója szerint rendezve! |
| 4. | Mely országokból jött **legalább hét** versenyző? Az ország kódját és a versenyzők számát írd ki, a legtöbbel kezdve, azonos számnál a kód szerint! |
| 5. | Milyen időt ért el **Valter Attila** az egyes szakaszokon? A szakasz sorszámát és az időt írd ki, a szakaszok sorrendjében! |
| 6. | **Szakaszonként** hányan értek célba, mennyi volt a legjobb és mennyi a leggyengébb idő? A szakaszok sorrendjében! |
| 7. | Kik azok, akik **nem fejezték be** mind a négy szakaszt? A nevüket és a teljesített szakaszok számát írd ki, a versenyző azonosítója szerint! Az is szerepeljen, aki egyetlen szakaszt sem fejezett be. |
| 8. | Mennyi volt a négy szakaszt teljesítő **magyar** versenyzők összesített ideje **másodpercben**? A nevet és az időt írd ki, a leggyorsabbal kezdve, azonos időnél a versenyző azonosítója szerint! |
| \* | Szorgalmi: **szakaszonként** hányan értek be a legjobb idővel, vagyis együtt a szakaszgyőztessel? A szakasz sorszámát, a legjobb időt és a létszámot írd ki, a szakaszok sorrendjében! |

## Segítség

### MariaDB-ben

- Időtartam másodpercben: `TIME_TO_SEC(t)`.

### T-SQL-ben

- Időtartam másodpercben: `DATEDIFF(second, '00:00:00', t)`.

### SQLite-ban

- Időtartam másodpercben: `unixepoch(t) - unixepoch('00:00:00')`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat** (16 sorból az első 6)

| rider | team |
|---|---|
| Valter Attila | CCC TEAM |
| Dina Márton | KOMETA XSTRA CYCLING TEAM |
| Karl Ádám | NATIONAL TEAM OF HUNGARY |
| Dina Dániel | NATIONAL TEAM OF HUNGARY |
| Orosz Gergő | NATIONAL TEAM OF HUNGARY |
| Istlstekker Zsolt | NATIONAL TEAM OF HUNGARY |

**4. feladat**

| country | riders |
|---|---:|
| HUN | 16 |
| ITA | 14 |
| BEL | 13 |
| AUS | 7 |
| ESP | 7 |
| NOR | 7 |

**5. feladat**

| stage | finish_time |
|---:|---|
| 1 | 02:48:04 |
| 2 | 03:38:20 |
| 3 | 03:48:33 |
| 4 | 03:55:53 |

**6. feladat**

| stage | finishers | best_time | worst_time |
|---:|---:|---|---|
| 1 | 114 | 02:48:04 | 03:01:47 |
| 2 | 113 | 03:38:20 | 03:38:20 |
| 3 | 111 | 03:48:33 | 03:49:29 |
| 4 | 109 | 03:55:53 | 04:08:31 |

**7. feladat**

| rider | stages |
|---|---:|
| Malecki Kamil | 1 |
| Dina Dániel | 0 |
| Istlstekker Zsolt | 0 |
| Bisolti Alessandro | 3 |
| Six Franklin | 2 |
| Vallee Boris | 2 |
| Osorio Carvajal Alejandro | 3 |
| Novak Carol-Eduard | 0 |
| Wermeser Zsombor | 0 |
| Jitaru Ciprian Ioan | 0 |

**8. feladat** (13 sorból az első 6)

| rider | total_seconds |
|---|---:|
| Valter Attila | 51050 |
| Dina Márton | 51050 |
| Szatmáry András | 51050 |
| Kusztor Péter | 51050 |
| Filutás Viktor | 51178 |
| Karl Ádám | 51203 |

**Szorgalmi**

| stage | best_time | riders |
|---:|---|---:|
| 1 | 02:48:04 | 65 |
| 2 | 03:38:20 | 113 |
| 3 | 03:48:33 | 105 |
| 4 | 03:55:53 | 93 |

## Forrás

A 2021. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_kozep/k_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; az ötödik szakaszt elhagytuk, mert ott a negyedik idői ismétlődtek.
