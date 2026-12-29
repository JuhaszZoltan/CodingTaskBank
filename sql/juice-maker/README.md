# Gyümölcslevek kiszállítása

**Középhaladó feladat: egy év kiszállításainak lekérdezése, dátumra szűréssel, összegzéssel és csoportosítással.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy alföldi őstermelő gyümölcslevet készít, és kartonban szállítja a partnereinek. Egy év összes kiszállítását feljegyezte. Most azt szeretné tudni, melyik italból fogy a legtöbb, melyik hónap volt a legerősebb, és hol vannak a legjobb vevői.

## A forrásfájl

### MariaDB-ben

A [`juice-maker.mariadb.sql`](juice-maker.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `juice_maker` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`juice-maker.tsql.sql`](juice-maker.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `juice_maker` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `juice_maker.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`juice-maker.sqlite.sql`](juice-maker.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`juices`**: a gyümölcslevek (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a gyümölcslé neve |

**`partners`**: a partnerek (44 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `contact_name` | a kapcsolattartó neve |
| `town` | a partner települése |

**`deliveries`**: a kiszállítások 2016-ban (1024 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `juice_id` | a gyümölcslé azonosítója, idegen kulcs a `juices` táblára |
| `partner_id` | a partner azonosítója, idegen kulcs a `partners` táblára |
| `delivered_on` | a kiszállítás napja |
| `boxes` | a kiszállított kartonok száma; egy kartonban **hat üveg** van |

A partnerek és a kiszállítások kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az egyik település neve hibás: `Soporon` szerepel `Sopron` helyett. Javítsd ki! |
| 3. | Hány **különböző** településen van partner? |
| 4. | Hány alkalommal szállítottak **Vácra**, és összesen hány kartont? |
| 5. | Mely településeken van **egynél több** partner? A település nevét és a partnerek számát írd ki, a legtöbbel kezdve! |
| 6. | Hány kartont szállítottak ki **2016 májusában** összesen, és mekkora volt a hónap legnagyobb szállítmánya? |
| 7. | Melyik **három ital** fogyott a legjobban? Az ital nevét és az eladott **üvegek** számát írd ki, a legtöbbel kezdve! |
| 8. | **Havonta** hány kartont szállítottak ki? Csak azok a hónapok kellenek, amelyekben **800-nál több** kartont, a hónap sorszáma szerint rendezve! |
| \* | Szorgalmi: mely partnerek nem rendeltek **soha** almalevet? A nevüket és a településüket írd ki, a partner azonosítója szerinti sorrendben! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `MONTH(d)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Hónap a dátumból: `MONTH(d)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| towns |
|---:|
| 37 |

**4. feladat**

| deliveries | boxes |
|---:|---:|
| 25 | 187 |

**5. feladat**

| town | partners |
|---|---:|
| Eger | 7 |
| Budapest | 2 |

**6. feladat**

| boxes | largest |
|---:|---:|
| 891 | 16 |

**7. feladat**

| juice | bottles |
|---|---:|
| bodzalé | 9114 |
| őszibaracklé | 8910 |
| áfonyalé | 8790 |

**8. feladat**

| month | boxes |
|---:|---:|
| 3 | 829 |
| 4 | 873 |
| 5 | 891 |
| 10 | 821 |
| 11 | 836 |

**Szorgalmi**

| contact_name | town |
|---|---|
| Kovács Anikó | Veszprém |
| Pataki Roland | Esztergom |
| Veres Dorina | Hatvan |
| Végh Róza | Hollókő |

## Forrás

A 2017. októberi középszintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_kozep/k_infoism_17okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
