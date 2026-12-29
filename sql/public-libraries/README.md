# Nyilvános könyvtárak

**Középhaladó feladat: 1375 könyvtár valódi címe, szövegrészek kezelésével, irányítószámokkal és különböző értékek megszámolásával.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Hol van a legközelebbi könyvtár? Az adatbázis 1375 magyarországi nyilvános könyvtár címét tartalmazza. Az irányítószám sokat elárul: a budapestiek 1-essel kezdődnek, a második és a harmadik számjegy pedig a kerület. Az 1139 például a XIII. kerület.

## A forrásfájl

### MariaDB-ben

A [`public-libraries.mariadb.sql`](public-libraries.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `public_libraries` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`public-libraries.tsql.sql`](public-libraries.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `public_libraries` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `public_libraries.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`public-libraries.sqlite.sql`](public-libraries.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`counties`**: a megyék és a főváros (20 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a megye neve |

**`postal_codes`**: az irányítószámok; egy településnek több is lehet (760 sor)

| oszlop | jelentése |
|---|---|
| `code` | az irányítószám szövegként, elsődleges kulcs |
| `town` | a település neve |
| `county_id` | a megye azonosítója, idegen kulcs a `counties` táblára |

**`libraries`**: a könyvtárak (1375 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a könyvtár neve |
| `postal_code` | az irányítószám, idegen kulcs a `postal_codes` táblára |
| `address` | a cím |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `counties` táblában a főváros `BP` néven szerepel. Javítsd ki `Budapest`-re! |
| 3. | Hány könyvtár nevében szerepel **bárhol** a `szakkönyvtár` szó, kis vagy nagy kezdőbetűvel? |
| 4. | Mely könyvtárak vannak a főváros **XV. kerületében**? A nevüket, az irányítószámukat és a címüket írd ki, az azonosító szerint rendezve! |
| 5. | **Kerületenként** hány könyvtár van Budapesten? A kerület két számjegyét és a könyvtárak számát írd ki, a legtöbbel kezdve! Csak a **húsznál több** könyvtárral rendelkező kerületek kellenek. |
| 6. | Mely településeken van **legalább 15** könyvtár? A település nevét és a könyvtárak számát írd ki, a legtöbbel kezdve, azonos számnál a település neve szerint! |
| 7. | **Megyénként** hány **településen** van könyvtár? Egy település akkor is egynek számít, ha több irányítószáma vagy több könyvtára van. Budapest ne szerepeljen! A legtöbbel kezdd, azonos számnál a megye azonosítója szerint rendezz! |
| \* | Szorgalmi: megyénként átlagosan hány könyvtár jut egy olyan településre, ahol van könyvtár? A megyét és az átlagot írd ki két tizedesjegyre kerekítve, az öt legnagyobb értékkel, Budapest nélkül! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.
- Szövegrész: `SUBSTRING(s, 2, 2)`, a 2. karaktertől két karakter.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Szövegrész: `SUBSTRING(s, 2, 2)`, a 2. karaktertől két karakter.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Szövegrész: `SUBSTR(s, 2, 2)`, a 2. karaktertől két karakter.
- A `LIKE` a kis- és nagybetűt csak az ékezet nélküli betűknél veszi egyformának.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| special_libraries |
|---:|
| 77 |

**4. feladat**

| name | postal_code | address |
|---|---|---|
| Csokonai Művelődési Központ Dokumentumtár és Információs Központ | 1153 | Bocskai u. 70-78. |
| Fővárosi Szabó Ervin Könyvtár Eötvös Könyvtára | 1153 | Eötvös u. 8. |
| Fővárosi Szabó Ervin Könyvtár Pestújhelyi Könyvtára | 1158 | Szűcs István u. 45. |

**5. feladat**

| district | libraries |
|---|---:|
| 08 | 64 |
| 05 | 37 |
| 09 | 34 |
| 11 | 28 |
| 14 | 27 |
| 01 | 22 |

**6. feladat**

| town | libraries |
|---|---:|
| Budapest | 355 |
| Debrecen | 33 |
| Kecskemét | 21 |
| Szeged | 21 |
| Győr | 20 |
| Pécs | 16 |
| Zalaegerszeg | 16 |
| Szolnok | 15 |

**7. feladat** (19 sorból az első 6)

| county | towns |
|---|---:|
| Pest | 113 |
| Szabolcs-Szatmár-Bereg | 43 |
| Fejér | 41 |
| Borsod-Abaúj-Zemplén | 36 |
| Jász-Nagykun-Szolnok | 36 |
| Bács-Kiskun | 34 |

**Szorgalmi**

| county | libraries_per_town |
|---|---:|
| Zala | 2.82 |
| Győr-Moson-Sopron | 2.47 |
| Vas | 2.41 |
| Hajdú-Bihar | 2.27 |
| Veszprém | 2.19 |

## Forrás

A 2020. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_kozep/k_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; egy hibás megyekódot kijavítottunk.
