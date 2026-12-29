# Maratonváltó

**Középhaladó feladat: egy futóverseny időeredményei, másodpercben tárolt idővel, csapatonkénti összegzéssel.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A maratonváltón hatfős csapatok indulnak, mindenki hét kilométert fut. Ha egy csapatban kevesebben vannak, valaki többször is sorra kerül. A verseny véget ért, de egy eredmény kimaradt az adatbázisból, így még nem lehet kihirdetni a végeredményt.

## A forrásfájl

### MariaDB-ben

A [`marathon-relay.mariadb.sql`](marathon-relay.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `marathon_relay` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`marathon-relay.tsql.sql`](marathon-relay.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `marathon_relay` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `marathon_relay.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`marathon-relay.sqlite.sql`](marathon-relay.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`runners`**: a futók (292 sor)

| oszlop | jelentése |
|---|---|
| `id` | a futó azonosítója, elsődleges kulcs |
| `name` | a futó neve |
| `birth_year` | a születés éve |
| `birth_month` | a születés hónapja |
| `team` | a csapat száma |
| `is_male` | férfi-e (logikai) |

**`laps`**: a lefutott körök (311 sor)

| oszlop | jelentése |
|---|---|
| `runner_id` | a futó azonosítója, idegen kulcs a `runners` táblára |
| `lap` | hányadik körben futott, 1-től 6-ig |
| `seconds` | a hét kilométer ideje **másodpercben** |

Az elsődleges kulcs a `runner_id` és a `lap` együtt.

A versenyzők és az eredmények kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Tóth Antal (azonosítója 1044) a csapata **4. körét** futotta, az ideje **2365 másodperc**. Vedd fel az eredményt! |
| 3. | Hány női és hány férfi futó indult? Két sort kérünk: a logikai értéket és a létszámot, a létszám szerint csökkenő sorrendben! |
| 4. | A versenyt **2016-ban** rendezték. Kik azok, akik abban az évben **legalább 49 évesek** lettek? A nevüket és az életkorukat írd ki, a legidősebbel kezdve, azonos életkornál az azonosító szerint! |
| 5. | Ki futotta a **tíz leggyorsabb női** kört? A nevet, a csapatot és az időt írd ki, a leggyorsabbal kezdve! |
| 6. | **Csapatonként** mennyi az összesített idő? A csapat számát és az időt írd ki, a leggyorsabb csapattal kezdve! |
| 7. | Kik futottak **egynél több** kört? A nevüket és a körök számát írd ki, a legtöbbel kezdve, azonos számnál az azonosító szerint! |
| 8. | **Körönként** mennyi volt az átlagos idő egész másodpercre kerekítve? A kör száma szerint rendezd! |
| \* | Szorgalmi: mely csapatokban volt **mindenki legalább 35 éves** 2016-ban? A csapat számát és a legfiatalabb tag életkorát írd ki, a csapat száma szerint! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| is_male | runners |
|---:|---:|
| 0 | 147 |
| 1 | 145 |

**4. feladat**

| name | age |
|---|---:|
| Bogdán Kitti | 50 |
| Dobos Luca | 50 |
| Szőke Szabolcs | 50 |
| Pap Enikő | 50 |
| Hegedüs Erika | 50 |
| Kocsis Dániel | 50 |
| Vass Martin | 50 |
| Németh János | 50 |
| Szalai Fanni | 49 |
| Sipos Fanni | 49 |
| Halász Marcell | 49 |
| Szilágyi Emese | 49 |
| Balázs Barna | 49 |
| Gulyás Aranka | 49 |

**5. feladat** (10 sorból az első 5)

| name | team | seconds |
|---|---:|---:|
| Váradi Mariann | 100 | 1708 |
| Budai Klára | 110 | 1710 |
| Novák Júlia | 146 | 1717 |
| Gulyás Lili | 108 | 1728 |
| Sipos Zita | 116 | 1737 |

**6. feladat** (52 sorból az első 5)

| team | total_seconds |
|---:|---:|
| 110 | 11840 |
| 146 | 12711 |
| 117 | 12853 |
| 104 | 12894 |
| 114 | 13122 |

**7. feladat** (20 sorból az első 5)

| name | laps |
|---|---:|
| László Szilvia | 2 |
| Orsós Brigitta | 2 |
| Major Róbert | 2 |
| Vincze Jolán | 2 |
| Fazekas Györgyi | 2 |

**8. feladat**

| lap | average_seconds |
|---:|---:|
| 1 | 2416 |
| 2 | 2403 |
| 3 | 2339 |
| 4 | 2381 |
| 5 | 2454 |
| 6 | 2425 |

**Szorgalmi**

| team | youngest_age |
|---:|---:|
| 107 | 39 |
| 113 | 40 |

## Forrás

A 2018. májusi középszintű informatika ismeretek érettségi 4. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_kozep/k_infoism_18maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
