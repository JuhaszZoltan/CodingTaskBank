# Tekebajnokság

**Középhaladó feladat: egy tekeverseny eredményhirdető táblázata, három szempont szerinti rendezéssel és összegzéssel.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A tekében kétféle dobás van. Teli dobásnál minden gurítás előtt felállítják mind a kilenc bábut, tarolásnál csak akkor, ha már mind eldőlt. Üres gurítás az, amelyik nem talál el semmit. A versenyzők több kört játszottak, minden körről egy sor készült. Állítsd össze a végeredményt!

## A forrásfájl

### MariaDB-ben

A [`ninepin-bowling.mariadb.sql`](ninepin-bowling.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `ninepin_bowling` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`ninepin-bowling.tsql.sql`](ninepin-bowling.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `ninepin_bowling` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `ninepin_bowling.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`ninepin-bowling.sqlite.sql`](ninepin-bowling.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`clubs`**: az egyesületek (46 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az egyesület neve |

**`players`**: a versenyzők, név helyett rajtszámmal (60 sor)

| oszlop | jelentése |
|---|---|
| `id` | a versenyző rajtszáma, elsődleges kulcs |
| `club_id` | az egyesület azonosítója, idegen kulcs a `clubs` táblára |
| `age_group` | a korcsoport: `A` vagy `B` |

**`rounds`**: a körök eredményei (190 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `player_id` | a versenyző rajtszáma, idegen kulcs a `players` táblára |
| `full_points` | a teli dobások pontja |
| `spare_points` | a tarolások pontja |
| `empty_throws` | az üres gurítások száma |

A versenyzők nevét elhagytuk, mindenkit a rajtszáma azonosít.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- Az 5. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | **Korcsoportonként** hány versenyző indult? A korcsoport szerint rendezd! |
| 3. | Kinek volt a `B` korcsoportban olyan köre, amelyben **legalább hét** üres gurítása volt? A rajtszámok egyszer szerepeljenek, növekvő sorrendben! |
| 4. | Melyik egyesület indította a **legtöbb** versenyzőt? A nevét és a versenyzők számát írd ki! |
| 5. | Az egyik versenyző beteg lett, és minden körére 0 pontot írtak be. Töröld azokat a köröket, amelyekben a teli dobások **és** a tarolások pontja is 0! Előbb nézd meg egy `SELECT`-tel, mit fogsz törölni. |
| 6. | **Versenyzőnként** mennyi volt a tarolások átlagos pontja két tizedesjegyre kerekítve? A rajtszámot és az átlagot írd ki, a legjobb öt átlaggal! |
| 7. | Készítsd el a `B` korcsoport **eredménytábláját**! Írd ki a rajtszámot, az összes pontot (teli és tarolás együtt), a tarolások összegét és az üres gurítások számát! Elöl az áll, akinek több az összes pontja; egyenlőségnél az, akinek több a tarolása; ha ez is egyenlő, akkor az, akinek kevesebb az üres gurítása. |
| \* | Szorgalmi: ki játszotta **korcsoportonként** a legjobb egyetlen kört? A korcsoportot, a rajtszámot, az egyesületet és a kör pontszámát írd ki, a korcsoport és a rajtszám szerint rendezve! Holtversenynél mindenki jelenjen meg. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat**

| age_group | players |
|---|---:|
| A | 36 |
| B | 24 |

**3. feladat**

| id |
|---:|
| 4 |
| 22 |
| 27 |
| 42 |

**4. feladat**

| club | players |
|---|---:|
| Zalaegerszeg am. | 3 |

**5. feladat:** az utasítás 2 sort érint.

**6. feladat**

| player_id | average_spare |
|---:|---:|
| 6 | 85.00 |
| 28 | 81.00 |
| 54 | 75.00 |
| 26 | 73.50 |
| 34 | 71.50 |

**7. feladat** (24 sorból az első 10)

| id | total_points | spare_points | empty_throws |
|---:|---:|---:|---:|
| 28 | 467 | 162 | 1 |
| 6 | 463 | 170 | 2 |
| 34 | 457 | 143 | 2 |
| 53 | 443 | 132 | 3 |
| 54 | 440 | 150 | 4 |
| 31 | 439 | 136 | 2 |
| 51 | 437 | 138 | 4 |
| 7 | 432 | 124 | 4 |
| 21 | 427 | 139 | 5 |
| 20 | 427 | 117 | 10 |

**Szorgalmi**

| age_group | id | club | points |
|---|---:|---|---:|
| A | 18 | EGIS am. | 154 |
| A | 40 | Arborétum Herény SE | 154 |
| B | 28 | Thermalpark Szentgotthárd VSE | 269 |

## Forrás

A 2018. októberi középszintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_kozep/k_infoism_18okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az eredmények az eredeti forráscsomagból valók, a versenyzők nevét elhagytuk.
