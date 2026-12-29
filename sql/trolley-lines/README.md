# Trolihálózat

**Középhaladó feladat: járatok és megállók kész kapcsolótáblával, amely a sorrendet is tárolja.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy város trolihálózatának adatait kaptad meg. Egy járat több megállóban is megáll, egy megállóban több járat is megáll, ráadásul a megállók **sorrendje** is számít. Ezért a kapcsolótáblában nem csak két azonosító van, hanem egy sorszám is.

## A forrásfájl

### MariaDB-ben

A [`trolley-lines.mariadb.sql`](trolley-lines.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `trolley_network` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`trolley-lines.tsql.sql`](trolley-lines.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `trolley_network` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `trolley_network.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`trolley-lines.sqlite.sql`](trolley-lines.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`stops`**: a megállók (18 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a megálló neve |
| `has_ticket_machine` | van-e jegyautomata (logikai) |
| `is_accessible` | akadálymentes-e (logikai) |

**`trolley_lines`**: a járatok (6 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a járat jele (`T1`, `T2`…) |
| `first_departure` | az első indulás ideje |
| `is_low_floor` | alacsony padlós-e (logikai) |

**`line_stops`**: melyik járat hol áll meg (kapcsolótábla) (36 sor)

| oszlop | jelentése |
|---|---|
| `line_id` | a járat azonosítója, idegen kulcs a `trolley_lines` táblára |
| `position` | hányadik megálló a járat útvonalán, 1-től számozva |
| `stop_id` | a megálló azonosítója, idegen kulcs a `stops` táblára |

Az elsődleges kulcs a `line_id` és a `position` együtt.

Az adatbázis minden járatnak csak az egyik irányát tárolja. A város és a járatok kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `Kórház` megállót átépítették, már akadálymentes. Módosítsd! |
| 3. | A `T3` járatot meghosszabbították: a `Ligetfürdő` után a **6. megállója** az új `Vadaspark` lett, amely akadálymentes, és van benne jegyautomata. Két `INSERT` kell hozzá, jó sorrendben. |
| 4. | Mely járatok indulnak **reggel 5 óra előtt**? A jelüket és az első indulásukat írd ki, a legkorábbival kezdve! |
| 5. | Mely `tér` végű megállókban **nincs** jegyautomata? A megálló azonosítója szerint rendezd! |
| 6. | Hol áll meg a `T3` járat? A sorszámot és a megálló nevét írd ki, az útvonal sorrendjében! |
| 7. | **Járatonként** hány megálló van? A legtöbbel kezdd, azonos számnál a járat jele szerint rendezz! |
| 8. | Mely megállókban áll meg **legalább három** járat? A nevüket és a járatok számát írd ki, a legtöbbel kezdve, azonos számnál a megálló azonosítója szerint! |
| 9. | Hol kell még akadálymentesíteni? Írd ki azokat a **nem akadálymentes** megállókat, amelyekben **alacsony padlós** járat is megáll! Minden megálló egyszer szerepeljen, az azonosítójával együtt, aszerint rendezve! |
| \* | Szorgalmi: melyik járattal juthatsz el átszállás nélkül az `Egyetem` megállótól a `Széchenyi tér` megállóig a tárolt irányban? Írd ki a járat jelét és a két megálló sorszámát! |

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

**4. feladat**

| name | first_departure |
|---|---|
| T5 | 04:20:00 |
| T2 | 04:35:00 |
| T3 | 04:50:00 |

**5. feladat**

| name |
|---|
| Hársfa tér |
| Vasöntő tér |

**6. feladat**

| position | name |
|---:|---|
| 1 | Pályaudvar |
| 2 | Piac tér |
| 3 | Malom utca |
| 4 | Révész utca |
| 5 | Ligetfürdő |
| 6 | Vadaspark |

**7. feladat**

| line | stops |
|---|---:|
| T1 | 7 |
| T4 | 7 |
| T2 | 6 |
| T3 | 6 |
| T6 | 6 |
| T5 | 5 |

**8. feladat**

| name | trolley_lines |
|---|---:|
| Széchenyi tér | 4 |
| Pályaudvar | 3 |
| Kórház | 3 |
| Egyetem | 3 |
| Piac tér | 3 |
| Könyvtár | 3 |
| Újtelep | 3 |

**9. feladat**

| id | name |
|---:|---|
| 4 | Malom utca |
| 10 | Szőlőhegy |
| 11 | Hársfa tér |
| 14 | Révész utca |
| 17 | Botanikus kert |

**Szorgalmi**

| line | from_position | to_position |
|---|---:|---:|
| T4 | 2 | 4 |

## Forrás

Az ötlet a 2021. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_kozep/k_infoism_21maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
