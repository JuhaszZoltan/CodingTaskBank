# Kockaverseny

**Középhaladó feladat: egy rosszul tervezett tábla átalakítása, az öt azonos szerepű oszlopból öt sor lesz.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy kockakirakó versenyen mindenki ötször próbálkozhatott. Aki az adatbázist készítette, az öt időt **öt külön oszlopba** tette. Elsőre logikusnak tűnik, de próbáld csak megkérdezni, ki volt a leggyorsabb: mind az öt oszlopot végig kellene nézned, és ha jövőre hat kísérlet lesz, minden lekérdezést át kell írni. Alakítsd át a táblát, és utána a kérdések maguktól egyszerűek lesznek!

## A forrásfájl

### MariaDB-ben

A [`cube-contest.mariadb.sql`](cube-contest.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `cube_contest` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`cube-contest.tsql.sql`](cube-contest.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `cube_contest` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `cube_contest.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`cube-contest.sqlite.sql`](cube-contest.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`countries`**: az országok (5 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az ország neve |

**`competitors`**: a versenyzők (12 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a versenyző neve |
| `country_id` | az ország azonosítója, idegen kulcs a `countries` táblára |
| `birth_year` | a születési év |

**`results`**: az eredmények, versenyzőnként egy sor; **ezt alakítod át** (12 sor)

| oszlop | jelentése |
|---|---|
| `competitor_id` | a versenyző azonosítója, elsődleges kulcs és idegen kulcs a `competitors` táblára |
| `time1` | az 1. kísérlet ideje másodpercben, vagy `NULL`, ha **nem sikerült** |
| `time2` | a 2. kísérlet ideje másodpercben, vagy `NULL`, ha **nem sikerült** |
| `time3` | a 3. kísérlet ideje másodpercben, vagy `NULL`, ha **nem sikerült** |
| `time4` | a 4. kísérlet ideje másodpercben, vagy `NULL`, ha **nem sikerült** |
| `time5` | az 5. kísérlet ideje másodpercben, vagy `NULL`, ha **nem sikerült** |

Az új táblában egy sor **egy kísérlet** legyen. Ugyanaz az adat a két formában:

| competitor_id | time1 | time2 | time3 | … |
|---:|---:|---:|---:|---|
| 1 | 10.62 | 9.25 | 9.00 | … |
| 3 | 13.55 | 14.57 | NULL | … |

| competitor_id | attempt | seconds |
|---:|---:|---:|
| 1 | 1 | 10.62 |
| 1 | 2 | 9.25 |
| 1 | 3 | 9.00 |
| … | … | … |

A versenyzők és az eredmények kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 4. feladattól kezdve csak az **új** `solves` táblát használd, a régi `results` táblát ne!
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Hozd létre a `solves` táblát! Oszlopai: `competitor_id` (idegen kulcs a versenyzőkre), `attempt` (a kísérlet sorszáma, csak 1 és 5 közötti szám lehet), `seconds` (az idő két tizedesjeggyel, `NULL` is lehet). Az elsődleges kulcs a `competitor_id` és az `attempt` együtt. |
| 3. | Töltsd át az adatokat a `results` táblából! Egy oszlop áttöltése így néz ki: `INSERT INTO solves (competitor_id, attempt, seconds) SELECT competitor_id, 1, time1 FROM results;` Írd meg a többit is, a sikertelen kísérletekkel együtt! |
| 4. | Ellenőrizd az áttöltést egyetlen lekérdezéssel: hány kísérlet volt összesen, hány sikerült, és hány nem? |
| 5. | Melyik volt a verseny **három leggyorsabb** kirakása? A versenyző nevét, az országát, a kísérlet sorszámát és az időt írd ki! |
| 6. | **Versenyzőnként** mennyi volt a legjobb idő, és hány kísérlet sikerült? A leggyorsabbal kezdd! |
| 7. | **Országonként** hány versenyző indult, és mennyi volt a sikeres kísérleteik átlagideje két tizedesjegyre kerekítve? A legjobb átlaggal kezdd! |
| 8. | Minden adat megvan az új táblában, a régire nincs többé szükség: töröld a `results` táblát! |
| \* | Szorgalmi: a verseny végeredménye úgy számolódik, hogy az öt idő közül a legjobb és a legrosszabb kiesik, és a maradék **három átlaga** számít. Számold ki két tizedesjegyre kerekítve azoknál, akiknek **mind az öt** kísérlete sikerült, a legjobbal kezdve! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két tizedesjegyű idő pontosan tárolva: `DECIMAL(5, 2)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két tizedesjegyű idő pontosan tárolva: `DECIMAL(5, 2)`.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Pontos tizedestört típus nincs, az idő `REAL` legyen.
- Az `attempt` korlátozása itt is `CHECK (attempt BETWEEN 1 AND 5)`.

## Minta a kimenethez

**4. feladat**

| solves | successful | failed |
|---:|---:|---:|
| 60 | 52 | 8 |

**5. feladat**

| name | country | attempt | seconds |
|---|---|---:|---:|
| Jakub Nowicki | Lengyelország | 1 | 8.10 |
| Jakub Nowicki | Lengyelország | 5 | 8.13 |
| Szalai Botond | Magyarország | 5 | 8.63 |

**6. feladat** (12 sorból az első 5)

| name | best | successful |
|---|---:|---:|
| Jakub Nowicki | 8.10 | 5 |
| Szalai Botond | 8.63 | 5 |
| Marko Perić | 8.95 | 4 |
| Somogyi Dániel | 9.32 | 5 |
| Theresa Gruber | 10.32 | 5 |

**7. feladat**

| country | competitors | average |
|---|---:|---:|
| Lengyelország | 2 | 10.96 |
| Magyarország | 4 | 11.68 |
| Szlovákia | 2 | 11.82 |
| Horvátország | 2 | 12.10 |
| Ausztria | 2 | 13.21 |

**Szorgalmi**

| name | final_average |
|---|---:|
| Jakub Nowicki | 9.05 |
| Szalai Botond | 9.62 |
| Somogyi Dániel | 10.26 |
| Theresa Gruber | 11.49 |
| Petra Sloboda | 11.55 |
| Tóth Hanna | 13.86 |
| Lukas Reiter | 15.05 |

> Ha a 4. feladatban a sikertelen kísérletek száma 0, vagy az összes kísérlet nem 60, az áttöltésnél maradt ki valami.

> Ha a 7. feladatban a versenyzők száma a valódi szám ötszöröse, gondolj arra, hogy egy versenyző a `solves` táblában öt sorban szerepel.

## Forrás

Az ötlet a 2023. októberi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_kozep/k_infoism_23okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
