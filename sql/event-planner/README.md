# Rendezvényszervező

**Vizsgaszintű feladat: egy rendezvényszervező cég decemberi naptára, dátumszámítással és egymást átfedő eseményekkel.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Decemberben mindenki egyszerre akar céges bulit. Egy rendezvényszervező iroda tizenkét rendezvényt vállalt el a hónapra, és most a naptárt, a díjakat és az ütközéseket nézi át. Kevés az adat, ezért minden eredményt fejben is ellenőrizhetsz.

## A forrásfájl

### MariaDB-ben

A [`event-planner.mariadb.sql`](event-planner.mariadb.sql) `UTF-8` kódolású szkript: létrehozza az `event_planner` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`event-planner.tsql.sql`](event-planner.tsql.sql) `UTF-8` kódolású szkript: létrehozza az `event_planner` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `event_planner.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`event-planner.sqlite.sql`](event-planner.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`venues`**: a helyszínek (8 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a helyszín neve |

**`event_types`**: a rendezvények típusai (5 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a típus neve |

**`contacts`**: a megrendelők kapcsolattartói (9 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kapcsolattartó neve |
| `company` | a cég neve, vagy `NULL`, ha nem ismert |

**`events`**: a rendezvények (12 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `contact_id` | a kapcsolattartó azonosítója, idegen kulcs a `contacts` táblára |
| `type_id` | a típus azonosítója, idegen kulcs az `event_types` táblára |
| `venue_id` | a helyszín azonosítója, idegen kulcs a `venues` táblára |
| `starts_on` | az első nap |
| `days` | hány napig tart |
| `people` | a résztvevők száma |

A cégek és a kapcsolattartók kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | **Nagy Béla** cégének a neve hiányzik. Írd be: `BugFix IT`! |
| 3. | Melyek a **legalább 100 fős** rendezvények? Az első napot, a céget és a létszámot írd ki, a legnagyobb létszámmal kezdve! |
| 4. | Melyik helyszínen **nincs** rendezvény? A nevét írd ki, az azonosító szerint! |
| 5. | **Típusonként** hány rendezvény van, és mennyi az átlagos létszám egy tizedesjegyre kerekítve? A legnagyobb átlaggal kezdd! |
| 6. | Egy **tréning** díja naponta 20 000 forint, és ehhez jön fejenként 1000 forint, a napok számától függetlenül. Mennyit fizetnek a tréningek megrendelői? A céget és a díjat írd ki, a legnagyobbal kezdve! |
| 7. | Meddig tartanak a **többnapos** rendezvények? A helyszínt, az első és az **utolsó** napot írd ki, a kezdés, azon belül az azonosító szerint! Egy december 1-jén kezdődő háromnapos rendezvény utolsó napja december 3. |
| 8. | Mely cégek rendeltek **egynél több** rendezvényt? A céget, a rendezvények számát és az összes résztvevőt írd ki, a legtöbb résztvevővel kezdve! |
| \* | Szorgalmi: mely rendezvények **esnek egybe**, legalább egy közös nappal? A két rendezvény azonosítóját írd ki úgy, hogy a kisebb álljon elöl, és minden pár csak egyszer szerepeljen! A két azonosító szerint rendezd. |

## Segítség

### MariaDB-ben

- Az egész számok átlaga tizedestört: `AVG(x)`.
- Napok hozzáadása: `DATE_ADD(d, INTERVAL n DAY)`.

### T-SQL-ben

- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Napok hozzáadása: `DATEADD(day, n, d)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Az egész számok átlaga tizedestört: `AVG(x)`.
- Napok hozzáadása: `date(d, '+' || n || ' days')`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| starts_on | company | people |
|---|---|---:|
| 2023-12-14 | Organic Gyógyszergyár | 230 |
| 2023-12-01 | Vaskalapos Hulladékhasznosító | 120 |
| 2023-12-01 | Organic Gyógyszergyár | 100 |

**4. feladat**

| venue |
|---|
| Balaton |
| Velencei-tó |
| Egyéb |

**5. feladat**

| event_type | events | average_people |
|---|---:|---:|
| céges rendezvény | 5 | 99.0 |
| beltéri | 2 | 50.0 |
| tréning | 4 | 40.0 |
| online | 1 | 30.0 |

**6. feladat**

| company | fee |
|---|---:|
| Organic Gyógyszergyár | 160000 |
| BugFix IT | 130000 |
| Kaqkk Kft. | 80000 |
| Hanta Pályázatíró Kft. | 70000 |

**7. feladat**

| venue | starts_on | ends_on |
|---|---|---|
| Szeged | 2023-12-01 | 2023-12-03 |
| Szeged | 2023-12-07 | 2023-12-09 |
| Debrecen | 2023-12-11 | 2023-12-13 |
| Pécs | 2023-12-13 | 2023-12-17 |

**8. feladat**

| company | events | people |
|---|---:|---:|
| Organic Gyógyszergyár | 2 | 330 |
| Kaqkk Kft. | 2 | 85 |
| Hanta Pályázatíró Kft. | 2 | 50 |

**Szorgalmi**

| first_event | second_event |
|---:|---:|
| 1 | 2 |
| 4 | 5 |
| 4 | 6 |
| 7 | 8 |
| 7 | 9 |
| 9 | 10 |
| 9 | 11 |
| 9 | 12 |
| 11 | 12 |

> Két időszaknak akkor van közös napja, ha mindkettő legkésőbb a másik utolsó napján elkezdődik. A párokhoz a táblát önmagával kapcsold össze.

## Forrás

A 2024. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_emelt/e_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók, az elérhetőségeket elhagytuk.
