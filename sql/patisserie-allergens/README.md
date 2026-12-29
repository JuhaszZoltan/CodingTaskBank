# Mentes cukrászda

**Haladó feladat: egy cukrászda allergénei kapcsolótáblával, hiányzó tápértékekkel és soronként összefűzött szövegekkel.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy cukrászda ételallergiásoknak is süt: van laktóz-, tej- és tojásmentes süteménye. A vendégnek pontosan tudnia kell, mi van az ételben, ezért minden termékhez feljegyezték az allergéneket. Segíts nekik összeállítani az étlapot!

## A forrásfájl

### MariaDB-ben

A [`patisserie-allergens.mariadb.sql`](patisserie-allergens.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `patisserie_allergens` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`patisserie-allergens.tsql.sql`](patisserie-allergens.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `patisserie_allergens` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `patisserie_allergens.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`patisserie-allergens.sqlite.sql`](patisserie-allergens.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`packagings`**: a kiszerelések (6 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kiszerelés, például `szelet` vagy `250g` |

**`products`**: a termékek (72 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a termék neve |
| `price` | az ára forintban |
| `packaging_id` | a kiszerelés azonosítója, idegen kulcs a `packagings` táblára |
| `carbohydrate` | a szénhidrát grammban, vagy `NULL`, ha nem ismert |
| `calories` | az energia kilokalóriában, vagy `NULL`, ha nem ismert |
| `lactose_free` | laktózmentes-e (logikai) |
| `milk_free` | tejmentes-e (logikai) |
| `egg_free` | tojásmentes-e (logikai) |

**`allergens`**: az allergének (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az allergén neve |

**`product_allergens`**: melyik termékben melyik allergén van (kapcsolótábla) (48 sor)

| oszlop | jelentése |
|---|---|
| `product_id` | a termék azonosítója, idegen kulcs a `products` táblára |
| `allergen_id` | az allergén azonosítója, idegen kulcs az `allergens` táblára |

Az elsődleges kulcs a `product_id` és az `allergen_id` együtt.

Ezek feladathoz készült adatok, valódi étrendhez ne használd őket.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az `Eklerfánk` ára **1350 forintra** nőtt. Módosítsd! |
| 3. | Mely termékeknél hiányzik a **kalóriaérték**? A nevüket írd ki, az azonosító szerint! |
| 4. | Hány **laktóz-, tej- és tojásmentes** termék van egyszerre, és mennyi az átlagos áruk egész forintra kerekítve? |
| 5. | Melyik a **három leggyakoribb** allergén? Az allergént és a termékek számát írd ki, a leggyakoribbal kezdve! |
| 6. | Mely `Vegán` kezdetű termékekben **nincs** egyetlen feljegyzett allergén sem? A nevet és az árat írd ki, a legolcsóbbal kezdve, azonos árnál az azonosító szerint! |
| 7. | **Kiszerelésenként** hány termék van, és ebből hány tojásmentes? A legtöbb termékkel kezdd, azonos számnál a kiszerelés azonosítója szerint rendezz! |
| 8. | A `Paleo` kezdetű **szeletes** süteményeket egész tortaként is árulják. Egy torta tizenkét szelet, és szeletenként 100 forinttal olcsóbb. Írd ki a torta nevét (`Paleo Eszti torta`) és az árát, a termék azonosítója szerint! |
| \* | Szorgalmi: mely termékekben van **legalább két** allergén, és melyek ezek? A termék nevét és az allergének **vesszővel elválasztott** felsorolását írd ki egy oszlopban, a termék azonosítója szerint! A felsorolásban az allergének azonosítója adja a sorrendet. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Szövegek összefűzése: `CONCAT(a, ' ', b)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.
- Egy csoport szövegei egy cellában: `GROUP_CONCAT(x ORDER BY y SEPARATOR ', ')`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Szövegek összefűzése: `CONCAT(a, N' ', b)`.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Egy csoport szövegei egy cellában: `STRING_AGG(x, N', ') WITHIN GROUP (ORDER BY y)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Szövegek összefűzése: `a || ' ' || b`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.
- Egy csoport szövegei egy cellában: `GROUP_CONCAT(x, ', ' ORDER BY y)`. A rendezés a 3.44-es verziótól működik benne.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| name |
|---|
| Diós hókifli |
| Kókuszos hókifli |
| Málnás kókusz mousse |
| Nagyi Kedvence |
| Növényi sajtos sós pogácsa |
| Sós omlós pogácsa |
| Vaníliás hókifli |

**4. feladat**

| products | average_price |
|---:|---:|
| 26 | 1811 |

**5. feladat**

| allergen | products |
|---|---:|
| szójalecitin | 22 |
| diófélék | 10 |
| szója | 5 |

**6. feladat**

| name | price |
|---|---:|
| Vegán erdei sajttorta | 1290 |
| Vegán almás karamellás csoki | 1350 |
| Vegán citromos málna | 1350 |
| Vegán habos meggyes | 1350 |
| Vegán meggyes gesztenye | 1350 |
| Vegán tejszínes vaníliás eper | 1350 |
| Vegán barackos linzike | 4200 |
| Vegán meggyes kakaós linzer | 4200 |

**7. feladat**

| packaging | products | egg_free |
|---|---:|---:|
| szelet | 40 | 12 |
| darab | 12 | 9 |
| pohár | 8 | 1 |
| 200g | 5 | 5 |
| 500g | 5 | 5 |
| 250g | 2 | 0 |

**8. feladat**

| cake | price |
|---|---:|
| Paleo Eszti torta | 15000 |
| Paleo Ferrero torta | 15000 |

**Szorgalmi**

| product | allergens |
|---|---|
| Eklerfánk | földimogyoró, szójalecitin |
| Feri dobosa | diófélék, szója |
| Paleo Eszti | diófélék, mandula |
| Répatorta | diófélék, szójalecitin |
| Snickers sajttorta | földimogyoró, szójalecitin |

## Forrás

A 2024. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_emelt/e_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
