# Parkolóház

**Vizsgaszintű feladat: egy ötszintes parkolóház egyhavi foglalásai, tartozásokkal és szintenkénti összesítéssel.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy belvárosi parkolóházban száz hely van öt szinten: autóknak, motoroknak és bicikliknek. A helyeket napra lehet lefoglalni, és a fizetés sokszor elmarad. A tulajdonos tudni szeretné, mennyi a tartozás, és ki tartozik a legtöbbel.

## A forrásfájl

### MariaDB-ben

A [`parking-garage.mariadb.sql`](parking-garage.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `parking_garage` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`parking-garage.tsql.sql`](parking-garage.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `parking_garage` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `parking_garage.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`parking-garage.sqlite.sql`](parking-garage.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`levels`**: a szintek (5 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szint neve |

**`vehicle_types`**: a járműtípusok (3 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a típus neve |

**`spots`**: a parkolóhelyek (100 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `label` | a felirat, például `P001` |
| `vehicle_type_id` | a járműtípus azonosítója, idegen kulcs a `vehicle_types` táblára |
| `level_id` | a szint azonosítója, idegen kulcs a `levels` táblára |
| `width` | a szélesség méterben |

**`users`**: a felhasználók (148 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a felhasználó neve |

**`bookings`**: a foglalások 2021 januárjában (3100 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `spot_id` | a parkolóhely azonosítója, idegen kulcs a `spots` táblára |
| `user_id` | a felhasználó azonosítója, idegen kulcs a `users` táblára |
| `booked_for` | melyik napra szól |
| `price` | a napi díj forintban |
| `paid` | kifizették-e (logikai) |

Az adatok kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Vegyél fel egy új járműtípust `Elektromos autó` néven! |
| 3. | A `P001` feliratú helyre töltő került. Állítsd át a típusát elektromos autóra! Az új típus azonosítóját allekérdezéssel keresd meg, ne írd be kézzel. |
| 4. | **Járműtípusonként** hány hely van, és ebből hány **pontosan 1,5 méter** széles? A legtöbb hellyel kezdd! |
| 5. | Mikorra foglalt **Kovács Anna**, és melyik helyre? A napot, a hely feliratát és a szint nevét írd ki, időrendben! |
| 6. | Mely felhasználók **nem foglaltak** januárban? A nevüket írd ki, az azonosító szerint! |
| 7. | **Szintenként** mennyi a foglalások teljes díja, és ennek hány százalékát fizették ki? A szintet, a díjat és a százalékot írd ki egy tizedesjegyre kerekítve, a szint azonosítója szerint! |
| 8. | Ki tartozik a legtöbbel a **motorkerékpáros** helyek után? Az öt legnagyobb tartozás kell: a név és a ki nem fizetett összeg, a legnagyobbal kezdve! |
| \* | Szorgalmi: mely helyeken parkolt januárban **egynél több** különböző felhasználó? A hely feliratát, a típusát és a felhasználók számát írd ki, a legtöbbel kezdve, azonos számnál a felirat szerint! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| vehicle_type | spots | narrow_spots |
|---|---:|---:|
| Gépkocsi | 63 | 20 |
| Motorkerékpár | 26 | 8 |
| Bicikli | 10 | 2 |
| Elektromos autó | 1 | 0 |

**5. feladat**

| booked_for | label | level |
|---|---|---|
| 2021-01-04 | P094 | 4. emelet |
| 2021-01-13 | P091 | 4. emelet |
| 2021-01-19 | P093 | 4. emelet |
| 2021-01-30 | P092 | 4. emelet |

**6. feladat** (30 sorból az első 5)

| name |
|---|
| Takács Benett |
| Oláh Áron |
| Szilágyi Márk |
| Török Benedek |
| Fehér Gergő |

**7. feladat**

| level | total_price | paid_percent |
|---|---:|---:|
| Földszint | 1065000 | 24.4 |
| 1. emelet | 710000 | 22.9 |
| 2. emelet | 710000 | 25.7 |
| 3. emelet | 710000 | 25.6 |
| 4. emelet | 710000 | 12.0 |

**8. feladat**

| name | debt |
|---|---:|
| Székely Nikolasz | 60000 |
| Nagy Bence | 30500 |
| Kovács Máté | 30000 |
| Pap Ármin | 29000 |
| Fazekas Sándor | 28500 |

**Szorgalmi**

| label | vehicle_type | users |
|---|---|---:|
| P093 | Motorkerékpár | 29 |
| P092 | Motorkerékpár | 28 |
| P095 | Motorkerékpár | 28 |
| P097 | Motorkerékpár | 28 |
| P096 | Motorkerékpár | 27 |
| P091 | Motorkerékpár | 25 |
| P098 | Motorkerékpár | 24 |
| P099 | Motorkerékpár | 23 |
| P094 | Motorkerékpár | 22 |
| P100 | Motorkerékpár | 21 |

## Forrás

A 2021. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_emelt/e_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
