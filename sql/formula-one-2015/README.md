# A Forma–1 2015-ös szezonja

**Haladó feladat: egy Forma–1-szezon minden rajt- és célpozíciója, a végén a világbajnoki pontverseny kiszámításával.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A 2015-ös Forma–1-szezonban 22 pilóta indult tizenkilenc versenyen. Az adatbázisban minden pilótához és minden versenyhez tartozik egy sor: honnan rajtolt, és hányadikként ért célba. Ebből a bajnokság végeredménye is kiszámítható.

## A forrásfájl

### MariaDB-ben

A [`formula-one-2015.mariadb.sql`](formula-one-2015.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `formula_one_2015` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`formula-one-2015.tsql.sql`](formula-one-2015.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `formula_one_2015` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `formula_one_2015.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`formula-one-2015.sqlite.sql`](formula-one-2015.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`teams`**: a csapatok (10 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a csapat neve |

**`drivers`**: a pilóták (22 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a pilóta neve |
| `birth_year` | a születés éve |
| `team_id` | a csapat azonosítója, idegen kulcs a `teams` táblára |

**`races`**: a versenynaptár (20 sor)

| oszlop | jelentése |
|---|---|
| `code` | a verseny hárombetűs kódja, elsődleges kulcs |
| `held_on` | a verseny napja |
| `name` | a nagydíj neve |
| `location` | a helyszín |
| `laps` | a körök száma |
| `lap_length` | egy kör hossza **méterben** |

**`results`**: az eredmények (kapcsolótábla) (418 sor)

| oszlop | jelentése |
|---|---|
| `driver_id` | a pilóta azonosítója, idegen kulcs a `drivers` táblára |
| `race_code` | a verseny kódja, idegen kulcs a `races` táblára |
| `grid_position` | a rajthely, vagy `NULL`, ha nem indult |
| `finish_position` | a helyezés, vagy `NULL`, ha nem ért célba |

Az elsődleges kulcs a `driver_id` és a `race_code` együtt.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A **Német Nagydíjat** 2015-ben nem rendezték meg. Töröld a versenynaptárból! |
| 3. | A **Brazil Nagydíj** helyszíne hibás, a versenyt São Paulóban futják. Írd át a helyszínt `São Paulo`-ra! |
| 4. | Kik nyertek versenyt, és **hányat**? A legtöbb győzelemmel kezdd! |
| 5. | Melyik volt az **öt leghosszabb** verseny? A nagydíj nevét és a távot írd ki **kilométerben**, három tizedesjeggyel! |
| 6. | Mire jutottak a fiatalok? Az **1990 után** született pilóták nevét, csapatát, születési évét és a szezonbeli legjobb helyezését írd ki, a legjobbal kezdve, azonos helyezésnél a pilóta azonosítója szerint! Aki egyszer sem ért célba, ne szerepeljen. |
| 7. | **Versenyenként** hányan indultak, és hányan estek ki? Kiesett az, akinek van rajthelye, de helyezése nincs. A nagydíj nevét és a két számot írd ki, a legtöbb kiesővel kezdve, azonos számnál időrendben! Az első öt sor elég. |
| 8. | Kik javítottak egy versenyen **legalább tíz helyet** a rajthelyükhöz képest? A pilótát, a nagydíjat, a rajthelyet és a helyezést írd ki, a legnagyobb javítással kezdve, azonos javításnál időrendben! |
| \* | Szorgalmi: számítsd ki a **világbajnoki pontversenyt**! Az első tíz helyezett sorrendben 25, 18, 15, 12, 10, 8, 6, 4, 2 és 1 pontot kap. A pilótát, a csapatát és az összes pontját írd ki, a legtöbb ponttal kezdve! Az első tíz pilóta elég. A végeredményt a szezon valódi végeredményével is összevetheted. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| driver | wins |
|---|---:|
| Lewis Hamilton | 10 |
| Nico Rosberg | 6 |
| Sebastian Vettel | 3 |

**5. feladat**

| race | distance_km |
|---|---:|
| Mexikói Nagydíj | 316.020 |
| Maláj Nagydíj | 310.408 |
| Szingapúri Nagydíj | 309.453 |
| Bahreini Nagydíj | 308.484 |
| Belga Nagydíj | 308.176 |

**6. feladat**

| driver | team | birth_year | best_position |
|---|---|---:|---:|
| Daniil Kvyat | Red Bull Renault | 1994 | 2 |
| Max Verstappen | STR Renault | 1997 | 4 |
| Felipe Nasr | Sauber Ferrari | 1992 | 5 |
| Carlos Sainz Jr. | STR Renault | 1994 | 7 |
| Alexander Rossi | Marussia Ferrari | 1991 | 12 |
| Roberto Merhi | Marussia Ferrari | 1991 | 12 |
| Will Stevens | Marussia Ferrari | 1991 | 13 |

**7. feladat**

| race | started | retired |
|---|---:|---:|
| Amerikai Nagydíj | 20 | 8 |
| Ausztrál Nagydíj | 18 | 7 |
| Brit Nagydíj | 20 | 7 |
| Osztrák Nagydíj | 20 | 6 |
| Maláj Nagydíj | 20 | 5 |

**8. feladat**

| driver | race | grid_position | finish_position |
|---|---|---:|---:|
| Sebastian Vettel | Kanadai Nagydíj | 18 | 5 |
| Carlos Sainz Jr. | Amerikai Nagydíj | 20 | 7 |
| Daniel Ricciardo | Olasz Nagydíj | 19 | 8 |
| Felipe Massa | Orosz Nagydíj | 15 | 4 |
| Sebastian Vettel | Abu Dhabi Nagydíj | 15 | 4 |
| Carlos Sainz Jr. | Monacói Nagydíj | 20 | 10 |
| Fernando Alonso | Magyar Nagydíj | 15 | 5 |
| Max Verstappen | Belga Nagydíj | 18 | 8 |
| Sebastian Vettel | Amerikai Nagydíj | 13 | 3 |

**Szorgalmi**

| driver | team | points |
|---|---|---:|
| Lewis Hamilton | Mercedes | 381 |
| Nico Rosberg | Mercedes | 322 |
| Sebastian Vettel | Ferrari | 278 |
| Kimi Raikkonen | Ferrari | 150 |
| Valtteri Bottas | Williams Mercedes | 136 |
| Felipe Massa | Williams Mercedes | 121 |
| Daniil Kvyat | Red Bull Renault | 95 |
| Daniel Ricciardo | Red Bull Renault | 92 |
| Sergio Perez | Force India Mercedes | 78 |
| Nico Hulkenberg | Force India Mercedes | 58 |

## Forrás

A 2019. májusi emelt szintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_emelt/e_infoism_19maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; ott a rajt- és a célpozíció oszlopa fel volt cserélve, ezt helyreállítottuk.
