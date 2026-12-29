# Gyógyvizek és fürdők

**Középhaladó feladat: magyarországi fürdők és gyógyvizek, kapcsolótáblával, hiányzó párok keresésével.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Magyarország tele van gyógyvizekkel: van, amelyiket isszák, és van, amelyikben fürdenek. Egy településen többféle gyógyvíz is feltörhet, és egyféle gyógyvíz sok településen megtalálható. Ezt a kapcsolatot egy külön tábla tárolja.

## A forrásfájl

### MariaDB-ben

A [`spa-waters.mariadb.sql`](spa-waters.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `spa_waters` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`spa-waters.tsql.sql`](spa-waters.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `spa_waters` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `spa_waters.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`spa-waters.sqlite.sql`](spa-waters.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`towns`**: a települések (138 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a település neve |

**`baths`**: a fürdők (140 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a fürdő neve |
| `town_id` | a település azonosítója, idegen kulcs a `towns` táblára |

**`waters`**: a gyógyvizek fajtái (10 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a gyógyvíz fajtája |
| `for_drinking` | iható-e, vagyis belsőleg használható-e (logikai) |
| `for_bathing` | fürdésre, vagyis külsőleg használható-e (logikai) |

**`town_waters`**: melyik településen melyik gyógyvíz van (kapcsolótábla) (60 sor)

| oszlop | jelentése |
|---|---|
| `town_id` | a település azonosítója, idegen kulcs a `towns` táblára |
| `water_id` | a gyógyvíz azonosítója, idegen kulcs a `waters` táblára |

Az elsődleges kulcs a `town_id` és a `water_id` együtt.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az egyik település neve hibás: `Agár` szerepel `Agárd` helyett. Javítsd ki! |
| 3. | Mely gyógyvizek használhatók **belsőleg és külsőleg is**? A nevüket írd ki, az azonosító szerint! |
| 4. | Mely fürdők nevében szerepel a `Kemping` szó? A fürdő és a település nevét írd ki, a fürdő azonosítója szerint! |
| 5. | Mely gyógyvizek találhatók meg **Egerben**? A nevüket írd ki, az azonosító szerint! |
| 6. | **Fajtánként** hány településen van gyógyvíz? A gyógyvizet és a települések számát írd ki, a legtöbbel kezdve, azonos számnál a gyógyvíz azonosítója szerint! |
| 7. | Mely településeken van **gyógyvíz, de fürdő nincs**? A nevüket írd ki, a település azonosítója szerint! Minden település egyszer szerepeljen. |
| 8. | Mely településeken van legalább **két fürdő**, és hányféle gyógyvíz található ott? A település nevét, a fürdők és a gyógyvizek számát írd ki, a legtöbb fürdővel kezdve, azonos számnál a település azonosítója szerint! Az is szerepeljen, ahol nincs gyógyvíz. |
| \* | Szorgalmi: mely gyógyvizek **nem** találhatók meg Budapesten? A nevüket írd ki, az azonosító szerint! |

## Segítség

### MariaDB-ben

- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.

### T-SQL-ben

- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| name |
|---|
| kénes gyógyvíz |
| radon tartalmú gyógyvíz |
| savanyú gyógyvíz |
| vasas gyógyvíz |
| jódos-brómos gyógyvíz |

**4. feladat**

| bath | town |
|---|---|
| Kerekestelepi Termálfürdő, Strand és Kemping | Debrecen |
| Liget Gyógyfürdő és Kemping | Gyomaendrőd |
| Nagybánhegyesi Termálfürdő és Kemping | Nagybánhegyes |

**5. feladat**

| water |
|---|
| radon tartalmú gyógyvíz |
| konyhasós gyógyvíz |
| jódos-brómos gyógyvíz |

**6. feladat**

| water | towns |
|---|---:|
| konyhasós gyógyvíz | 11 |
| jódos-brómos gyógyvíz | 10 |
| földes-meszes gyógyvíz | 9 |
| alkalikus gyógyvíz | 8 |
| kénes gyógyvíz | 5 |
| radon tartalmú gyógyvíz | 5 |
| savanyú gyógyvíz | 5 |
| keserű sós gyógyvíz | 4 |
| vasas gyógyvíz | 2 |
| egyszerű gyógyvíz | 1 |

**7. feladat** (17 sorból az első 6)

| town |
|---|
| Alag |
| Balatonfüred |
| Balf |
| Bükkfürdő |
| Csopak |
| Fonyód |

**8. feladat**

| town | baths | waters |
|---|---:|---:|
| Budapest | 11 | 7 |
| Demjén | 3 | 0 |
| Eger | 2 | 3 |
| Egerszalók | 2 | 0 |
| Kiskunfélegyháza | 2 | 0 |
| Lakitelek | 2 | 0 |
| Miskolctapolca | 2 | 1 |
| Nagyatád | 2 | 0 |
| Nyíregyháza | 2 | 1 |
| Tiszakécske | 2 | 0 |

**Szorgalmi**

| water |
|---|
| savanyú gyógyvíz |
| alkalikus gyógyvíz |
| vasas gyógyvíz |

> Ha egyszerre két „több” oldali táblát kapcsolsz össze, a sorok megsokszorozódnak: a 11 budapesti fürdő és a 7 gyógyvíz 77 sort ad. Ezért kell a `COUNT(DISTINCT …)`.

## Forrás

A 2024. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
