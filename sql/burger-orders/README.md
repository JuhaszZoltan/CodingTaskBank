# Hamburgerező

**Haladó feladat: egy hamburgerező egynapi ötszáz rendelése, csúcsidővel, rendelési értékkel és hiányzó italokkal.** Ajánlott idő: 90 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy hamburgerező reggel nyolctól este nyolcig ötszáz rendelést kapott egyetlen nap alatt. A tulajdonos sok mindent szeretne belőlük kiolvasni: mikor kell több ember a konyhába, mi fogy a legjobban, és ki felejtett el inni valamit az ebédhez.

## A forrásfájl

### MariaDB-ben

A [`burger-orders.mariadb.sql`](burger-orders.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `burger_orders` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`burger-orders.tsql.sql`](burger-orders.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `burger_orders` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `burger_orders.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`burger-orders.sqlite.sql`](burger-orders.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`categories`**: az étlap kategóriái (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kategória neve |

**`menu_items`**: az étlap (55 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az étel vagy az ital neve |
| `price` | az ára forintban |
| `category_id` | a kategória azonosítója, idegen kulcs a `categories` táblára |

**`customers`**: a vevők (125 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a vevő neve |

**`orders`**: a nap rendelései (500 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `customer_id` | a vevő azonosítója, idegen kulcs a `customers` táblára |
| `ordered_at` | a rendelés időpontja |

**`order_items`**: a rendelések tételei (1965 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `order_id` | a rendelés azonosítója, idegen kulcs az `orders` táblára |
| `menu_item_id` | a tétel azonosítója az étlapon, idegen kulcs a `menu_items` táblára |
| `quantity` | a darabszám |

A vevők és az árak kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `Grill pizza 32 cm` ára elírás miatt 23 000 forint. Javítsd **2300**-ra! |
| 3. | Új étel kerül az étlapra: a `Boston tészta` 2200 forintba kerül, és a `Tészta` kategóriába tartozik. Vedd fel! |
| 4. | **Kategóriánként** hány tétel van az étlapon, és mennyi a legolcsóbb, a legdrágább és az átlagos ár? Az átlagot egész forintra kerekítsd, és a kategória azonosítója szerint rendezz! |
| 5. | Mely órákban érkezett **legalább 43** rendelés? Az órát és a rendelések számát írd ki, a legforgalmasabbal kezdve, azonos számnál az óra szerint! |
| 6. | Mit nem rendelt **senki**? A tétel nevét és a kategóriáját írd ki, a tétel azonosítója szerint! |
| 7. | Ki költötte a legtöbbet a nap folyamán? Az **öt legtöbbet fizető** vevő nevét, rendeléseinek számát és a fizetett összeget írd ki, a legnagyobbal kezdve! |
| 8. | Hány olyan rendelés volt, amelyben **hamburger igen, üdítő viszont nem** szerepelt? |
| \* | Szorgalmi: mi fogyott a legjobban **kategóriánként**? A kategóriát, a tételt és az eladott darabszámot írd ki, a kategória, azon belül a tétel azonosítója szerint! Holtversenynél mindegyik tétel jelenjen meg. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Óra az időből: `HOUR(t)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Óra az időből: `DATEPART(hour, t)`.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Óra az időből: `CAST(strftime('%H', t) AS INTEGER)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| category | items | cheapest | most_expensive | average_price |
|---|---:|---:|---:|---:|
| Hamburger | 6 | 2200 | 3200 | 2667 |
| Pizza | 10 | 2100 | 5000 | 3210 |
| Tészta | 12 | 1800 | 2990 | 2411 |
| Köret | 6 | 890 | 1590 | 1275 |
| Szósz | 10 | 250 | 450 | 377 |
| Üdítő | 9 | 250 | 550 | 443 |
| Desszert | 3 | 800 | 990 | 893 |

**5. feladat**

| hour | orders |
|---:|---:|
| 12 | 72 |
| 8 | 44 |
| 13 | 43 |
| 15 | 43 |

**6. feladat**

| item | category |
|---|---|
| Palacsinta mix | Desszert |
| Tiramisu | Desszert |
| Boston tészta | Tészta |

**7. feladat**

| customer | orders | paid |
|---|---:|---:|
| Varga Noel | 9 | 95200 |
| Antal Bendegúz | 9 | 89850 |
| Boros Zsolt | 9 | 86970 |
| Szabó Luca | 9 | 85420 |
| Kovács Máté | 8 | 83320 |

**8. feladat**

| orders |
|---:|
| 114 |

**Szorgalmi**

| category | item | sold |
|---|---|---:|
| Hamburger | Halas burger | 65 |
| Pizza | Boston pizza 32 cm | 62 |
| Tészta | Con Salmone | 66 |
| Köret | Kukoricasaláta | 55 |
| Szósz | Majonéz | 62 |
| Üdítő | Naturaqua | 59 |
| Desszert | Somlói | 41 |

> A szorgalmi feladathoz jó a `RANK() OVER (PARTITION BY … ORDER BY … DESC)`: holtversenynél ugyanazt a helyezést adja.

## Forrás

A 2023. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_emelt/e_infoism_23okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; néhány elírást kijavítottunk.
