# Magyarország városai

**Középhaladó feladat: valódi adatok 346 városról, szűréssel, három tábla összekapcsolásával és csoportosítással.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Magyarországon 2013 nyarán 346 város volt. Melyik a legnagyobb területű? Hányan laknak megyei jogú városban? Hány olyan város van, amelynek a kistérségét nem a saját járásáról nevezték el? Az adatbázisból minden kiderül.

## A forrásfájl

### MariaDB-ben

A [`hungarian-towns.mariadb.sql`](hungarian-towns.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `hungarian_towns` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`hungarian-towns.tsql.sql`](hungarian-towns.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `hungarian_towns` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `hungarian_towns.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`hungarian-towns.sqlite.sql`](hungarian-towns.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`counties`**: a megyék és a főváros (20 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a megye neve |

**`town_types`**: a várostípusok (5 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a típus neve, például `megyei jogú város` |

**`towns`**: a városok (346 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a város neve |
| `type_id` | a várostípus azonosítója, idegen kulcs a `town_types` táblára |
| `county_id` | a megye azonosítója, idegen kulcs a `counties` táblára |
| `district` | a járás neve |
| `subregion` | a kistérség neve |
| `population` | a lakosok száma |
| `area_km2` | a terület négyzetkilométerben |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Mely városok nevében szerepel **bárhol** a `vásár` szórészlet? A nevüket és a lakosok számát írd ki, a legnépesebbel kezdve! |
| 3. | Mely városok területe **nagyobb 400 km²-nél**? A nevüket, a lakosok számát és a területüket írd ki, a lakosok száma szerint csökkenő sorrendben! |
| 4. | Fejér megyében mely városok lakossága haladja meg a **15 000** főt? A megyét a neve alapján keresd! A nevüket és a lakosok számát írd ki, a legnépesebbel kezdve! |
| 5. | **Várostípusonként** hány város van, és hányan élnek bennük összesen? A főváros ne szerepeljen! A legtöbb városnál kezdd! |
| 6. | Melyik öt városban a legnagyobb a **népsűrűség**? Írd ki a nevüket és az egy négyzetkilométerre jutó lakosok számát egészre kerekítve, a legsűrűbben lakottal kezdve! |
| 7. | **Megyénként** hány olyan város van, ahol a kistérség neve **nem egyezik** a járás nevével? Csak azok a megyék kellenek, ahol **nyolcnál több** ilyen város van, a legtöbbel kezdve, azonos számnál a megye neve szerint! |
| \* | Szorgalmi: mely városok népesebbek a **saját megyéjük** városainak átlagánál legalább négyszer? A várost, a megyét és a lakosok számát írd ki, a legnépesebbel kezdve! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat**

| name | population |
|---|---:|
| Hódmezővásárhely | 46522 |
| Vásárosnamény | 8670 |
| Martonvásár | 5811 |
| Pétervására | 2464 |

**3. feladat**

| name | population | area_km2 |
|---|---:|---:|
| Budapest | 1740041 | 525.09 |
| Debrecen | 207594 | 461.66 |
| Hódmezővásárhely | 46522 | 487.98 |

**4. feladat**

| name | population |
|---|---:|
| Székesfehérvár | 101722 |
| Dunaújváros | 48010 |

**5. feladat**

| town_type | towns | total_population |
|---|---:|---:|
| város | 170 | 1113438 |
| járásszékhely város | 152 | 2138754 |
| megyeszékhely megyei jogú város | 18 | 1773387 |
| megyei jogú város | 5 | 270501 |

**6. feladat**

| name | density |
|---|---:|
| Budapest | 3314 |
| Szigethalom | 1912 |
| Diósd | 1656 |
| Dunakeszi | 1299 |
| Budaörs | 1255 |

**7. feladat**

| county | towns |
|---|---:|
| Pest | 18 |
| Békés | 9 |
| Szabolcs-Szatmár-Bereg | 9 |

**Szorgalmi**

| name | county | population |
|---|---|---:|
| Debrecen | Hajdú-Bihar | 207594 |
| Szeged | Csongrád | 170052 |
| Miskolc | Borsod-Abaúj-Zemplén | 166823 |
| Pécs | Baranya | 156801 |
| Győr | Győr-Moson-Sopron | 131564 |
| Nyíregyháza | Szabolcs-Szatmár-Bereg | 117658 |
| Kecskemét | Bács-Kiskun | 114226 |
| Székesfehérvár | Fejér | 101722 |
| Szombathely | Vas | 79348 |
| Szolnok | Jász-Nagykun-Szolnok | 74341 |
| Tatabánya | Komárom-Esztergom | 70003 |
| Kaposvár | Somogy | 67686 |
| Érd | Pest | 65277 |
| Veszprém | Veszprém | 64024 |
| Békéscsaba | Békés | 63752 |
| Eger | Heves | 56166 |

## Forrás

A 2017. májusi középszintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_kozep/k_infoism_17maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók, a 2013. július 15-i állapotot mutatják (a lap forrása: Wikipédia).
