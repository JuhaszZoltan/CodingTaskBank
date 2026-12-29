# Tésztaüzem

**Haladó feladat: egy tésztaüzem két havi rendelései hatezer tétellel, bevétellel, önmagával összekapcsolt táblával és ablakfüggvénnyel.** Ajánlott idő: 90 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy családi tésztaüzem hetvenhat féle száraztésztát készít, sokat fél- és egykilós csomagolásban is. Az adatbázisban a november és december összes rendelése megvan. Az üzem vezetője a karácsonyi forgalmat szeretné kiértékelni.

## A forrásfájl

### MariaDB-ben

A [`pasta-factory.mariadb.sql`](pasta-factory.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `pasta_factory` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`pasta-factory.tsql.sql`](pasta-factory.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `pasta_factory` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `pasta_factory.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`pasta-factory.sqlite.sql`](pasta-factory.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`categories`**: a kategóriák (9 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kategória neve |

**`pastas`**: a tészták (76 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a tészta neve; két kiszerelésben is szerepelhet |
| `grams` | a csomag tömege grammban |
| `price` | a csomag ára forintban |
| `category_id` | a kategória azonosítója, idegen kulcs a `categories` táblára |

**`customers`**: a vevők (148 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a vevő neve |

**`orders`**: a rendelések (1039 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `customer_id` | a vevő azonosítója, idegen kulcs a `customers` táblára |
| `ordered_on` | a rendelés napja |

**`order_items`**: a rendelések tételei (5832 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `order_id` | a rendelés azonosítója, idegen kulcs az `orders` táblára |
| `pasta_id` | a tészta azonosítója, idegen kulcs a `pastas` táblára |
| `quantity` | a csomagok száma |
| `unit_price` | egy csomag ára a rendeléskor |

A vevők kitaláltak. Egy tétel értéke `quantity * unit_price`. A rendeléskori árat azért tároljuk külön, mert a `pastas` táblában az ár később változhat.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Új termék érkezett: a **Piroska mama csigatésztája**, 500 grammos, 530 forint, az `Új termékek` kategóriában. Vedd fel! |
| 3. | Mikor rendelt **Juhász Zsombor**, és mennyit fizetett alkalmanként? A dátumot és a végösszeget írd ki, időrendben! |
| 4. | Melyik **öt tésztából** adták el a legtöbb **kilogrammot**? A nevet és a tömeget írd ki egy tizedesjegyre kerekítve! A fél- és az egykilós csomag együtt számít. |
| 5. | **Kategóriánként** hány termék van, és mennyi a bevétel? Az üres kategóriák is szerepeljenek, **nullával**. A legnagyobb bevétellel kezdd, azonos bevételnél a kategória azonosítója szerint rendezz! |
| 6. | Mennyit **spórol**, aki két félkilós csomag helyett egy egykilósat vesz? Azok a tészták kellenek, amelyek mindkét kiszerelésben kaphatók, és a különbség **legalább 20 forint**. A nevet és a megtakarítást írd ki, a legnagyobbal kezdve, azonos összegnél a félkilós azonosítója szerint! |
| 7. | Hány rendelés volt **havonta**, és mennyi egy rendelés átlagos értéke egész forintra kerekítve? A hónapok sorrendjében! Az átlaghoz előbb rendelésenként kell összegezned. |
| 8. | Kik **maradtak el**, vagyis ki rendelt novemberben, de decemberben már nem? A nevüket írd ki, a vevő azonosítója szerint! |
| \* | Szorgalmi: melyik **három termék** hozta a legtöbb bevételt az egyes kategóriákban? A kategóriát, a helyezést, a nevet, a kiszerelést és a bevételt írd ki, a kategória azonosítója, azon belül a helyezés szerint! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `MONTH(d)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `IFNULL(x, 0)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Hónap a dátumból: `MONTH(d)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `ISNULL(x, 0)`.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `IFNULL(x, 0)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| ordered_on | total |
|---|---:|
| 2019-11-04 | 6000 |
| 2019-11-08 | 9360 |
| 2019-11-09 | 11740 |
| 2019-11-19 | 3810 |
| 2019-11-24 | 21620 |
| 2019-12-14 | 25070 |
| 2019-12-22 | 15960 |

**4. feladat**

| pasta | kilograms |
|---|---:|
| Csavartcső - 4 tojásos | 719.5 |
| Nagykocka - 4 tojásos | 692.0 |
| Közepes tarhonya - 8 tojásos | 688.5 |
| Szarvacska - 4 tojásos | 686.0 |
| Szélesmetélt - 4 tojásos | 680.5 |

**5. feladat**

| category | products | income |
|---|---:|---:|
| Levestészták | 20 | 5281850 |
| Körettészták | 20 | 4418000 |
| Metéltek, csuszák, lasagne | 19 | 4378500 |
| Tarhonyák | 11 | 2734130 |
| Makarónik, spagettik | 6 | 1221360 |
| Durum és zöldséges tészták | 0 | 0 |
| 4 tojásos tészták | 0 | 0 |
| 8 tojásos tészták | 0 | 0 |
| Új termékek | 1 | 0 |

**6. feladat** (17 sorból az első 6)

| pasta | saving |
|---|---:|
| Lúdgége - 8 tojásos | 40 |
| Eperkocka - 8 tojásos | 20 |
| Zabhegy - 8 tojásos | 20 |
| Aprócsiga - 8 tojásos | 20 |
| Szalageper - 8 tojásos | 20 |
| Apró tarhonya - 8 tojásos | 20 |

**7. feladat**

| month | orders | average_order |
|---:|---:|---:|
| 11 | 516 | 17351 |
| 12 | 523 | 17362 |

**8. feladat**

| name |
|---|
| Sipos Hunor |
| Nagy Hanna |

**Szorgalmi**

| category | place | pasta | grams | income |
|---|---:|---|---:|---:|
| Levestészták | 1 | Lúdgége - 8 tojásos | 1000 | 613200 |
| Levestészták | 2 | Zabhegy - 8 tojásos | 1000 | 432960 |
| Levestészták | 3 | Aprócsiga - 8 tojásos | 1000 | 428260 |
| Tarhonyák | 1 | Apró tarhonya - 8 tojásos | 1000 | 453560 |
| Tarhonyák | 2 | Közepes tarhonya - 8 tojásos | 1000 | 418000 |
| Tarhonyák | 3 | Nagy csipetke - 4 tojásos | 1000 | 339000 |
| Metéltek, csuszák, lasagne | 1 | Nagykocka - 8 tojásos | 1000 | 376280 |
| Metéltek, csuszák, lasagne | 2 | Nagykocka - 4 tojásos | 1000 | 348480 |
| Metéltek, csuszák, lasagne | 3 | Szélesmetélt - 4 tojásos | 1000 | 316800 |
| Körettészták | 1 | Szarvacska - 4 tojásos | 1000 | 313600 |
| Körettészták | 2 | Csavartcső - 4 tojásos | 1000 | 311040 |
| Körettészták | 3 | Medvehagymás orsó | 500 | 310100 |
| Makarónik, spagettik | 1 | Céklás spagetti | 500 | 347900 |
| Makarónik, spagettik | 2 | Paradicsomos spagetti | 500 | 262200 |
| Makarónik, spagettik | 3 | Durum makaróni | 500 | 178220 |

> Egy táblát önmagával is összekapcsolhatsz, ha kétszer, két különböző rövid névvel írod be. Így hasonlíthatod össze a félkilós és az egykilós csomag árát.

> A szorgalmi feladathoz: `ROW_NUMBER() OVER (PARTITION BY … ORDER BY … DESC)` kategóriánként sorszámoz. Az eredményére csak kívülről szűrhetsz.

## Forrás

A 2020. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_emelt/e_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; az egész év helyett csak az utolsó két hónapot vettük át.
