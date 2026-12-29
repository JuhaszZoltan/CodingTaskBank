# Oldtimer autókölcsönző

**Vizsgaszintű feladat: egy veterán autókat kölcsönző cég egyhavi bérlései, bevétellel és soha ki nem bérelt autókkal.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Trabant, DeLorean, Ferrari: egy kölcsönző ötven régi autót ad bérbe esküvőre, fotózásra, forgatásra. Januárban több mint hatszáz bérlést rögzítettek. Nézd meg, melyik típus és melyik kategória hozza a legtöbb pénzt!

## A forrásfájl

### MariaDB-ben

A [`oldtimer-rental.mariadb.sql`](oldtimer-rental.mariadb.sql) `UTF-8` kódolású szkript: létrehozza az `oldtimer_rental` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`oldtimer-rental.tsql.sql`](oldtimer-rental.tsql.sql) `UTF-8` kódolású szkript: létrehozza az `oldtimer_rental` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `oldtimer_rental.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`oldtimer-rental.sqlite.sql`](oldtimer-rental.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`categories`**: a kategóriák (6 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kategória neve |

**`cars`**: az autók (50 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `plate` | a rendszám |
| `color` | a szín |
| `model` | a típus; egy típusból több autó is lehet |
| `year` | az évjárat |
| `daily_price` | egy nap ára forintban |
| `category_id` | a kategória azonosítója, idegen kulcs a `categories` táblára |

**`rentals`**: a bérlések 2019 januárjában (606 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `car_id` | az autó azonosítója, idegen kulcs a `cars` táblára |
| `days` | hány napra bérelték |
| `created_at` | a rögzítés ideje |

Az adatok kitaláltak. Egy bérlés díja a napok számának és a napi árnak a szorzata.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az egyik `Tatra 603` tévedésből a `Motorkerékpár` kategóriába került. Tedd át a `Szocialista` kategóriába! |
| 3. | Új autó érkezett. Vedd fel: rendszáma `OT44-01`, színe `Fekete-piros`, típusa `GMC Vandura`, évjárata 1983, napi ára 18 000 forint, a kategóriája `Különleges`! |
| 4. | Milyen **limuzinok** vannak? A rendszámot, a típust, a színt és az évjáratot írd ki, a legrégebbivel kezdve, azonos évjáratnál az azonosító szerint! |
| 5. | **Kategóriánként** hány autó van, és mennyi a legkisebb és a legnagyobb napi ár? Az a kategória is szerepeljen, amelyikben nincs autó, ott az árak helyén `NULL` áll. A kategória azonosítója szerint rendezd! |
| 6. | Melyik **öt típust** bérelték a legtöbb napra? A típust és a napok számát írd ki! Egy típus összes autója együtt számít. |
| 7. | **Kategóriánként** mennyi volt a bevétel, és ez az összes bevétel hány százaléka? A kategóriát, a bevételt és a százalékot írd ki egy tizedesjegyre kerekítve, a legnagyobb bevétellel kezdve! |
| 8. | Mely autókat **nem bérelte ki** senki? A rendszámot és a típust írd ki, az azonosító szerint! |
| \* | Szorgalmi: melyik autó hozta a legtöbbet **kategóriánként**? A kategóriát, a rendszámot, a típust és a bevételt írd ki, a legnagyobb bevétellel, azonos bevételnél a kisebb azonosítóval kezdve! Holtversenynél mindegyik autó jelenjen meg. |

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

| plate | model | color | year |
|---|---|---|---:|
| OT43-35 | Lincoln Continental 1968 | Ezüst | 1968 |
| OT43-36 | Lincoln Continental 1968 | Arany | 1968 |
| OT43-37 | Lincoln Continental 1968 | Szürke | 1968 |
| OT43-13 | Cadillac Fleetwood Brougham | Zöld | 1972 |
| OT43-15 | Cadillac Fleetwood Brougham | Ezüst | 1972 |
| OT43-14 | Cadillac Fleetwood Brougham | Zöld | 1973 |
| OT43-42 | Jaguar XJ-6 | Kék | 1981 |
| OT43-39 | Jaguar XJ-6 | Piros | 1983 |
| OT43-40 | Jaguar XJ-6 | Ezüst | 1990 |
| OT43-41 | Jaguar XJ-6 | Piros | 1991 |

**5. feladat**

| category | cars | cheapest | most_expensive |
|---|---:|---:|---:|
| Antik | 3 | 10000 | 10000 |
| Limuzin | 10 | 7000 | 15000 |
| Különleges | 8 | 5500 | 140000 |
| Sport | 13 | 10000 | 18000 |
| Szocialista | 17 | 2500 | 5000 |
| Motorkerékpár | 0 | NULL | NULL |

**6. feladat**

| model | days |
|---|---:|
| Tatra 603 | 172 |
| Moszkvics 408 | 139 |
| DeLorean DMC-12 | 137 |
| Jaguar XJ-6 | 136 |
| VAZ-2102 Zsiguli | 129 |

**7. feladat**

| category | income | income_percent |
|---|---:|---:|
| Különleges | 6484500 | 35.3 |
| Sport | 5326000 | 29.0 |
| Limuzin | 3209000 | 17.5 |
| Szocialista | 2274500 | 12.4 |
| Antik | 1080000 | 5.9 |

**8. feladat**

| plate | model |
|---|---|
| OT43-48 | Pontiac Trans Firebird KITT Edition |
| OT44-01 | GMC Vandura |

**Szorgalmi**

| category | plate | model | income |
|---|---|---|---:|
| Különleges | OT43-07 | DeLorean DMC-12 Vissza a jövőbe karosszériával | 4340000 |
| Sport | OT43-17 | Ferrari Spider 1992 | 666000 |
| Limuzin | OT43-13 | Cadillac Fleetwood Brougham | 480000 |
| Limuzin | OT43-14 | Cadillac Fleetwood Brougham | 480000 |
| Antik | OT43-34 | Mercedes 230 | 380000 |
| Szocialista | OT43-08 | Moszkvics 408 | 195000 |

> A szorgalmi feladatban az autónkénti bevételt számold ki előbb, `WITH income AS (…)` részben, és ebből válaszd ki a legnagyobbat.

## Forrás

A 2020. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_emelt/e_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; néhány elírást és egy hibás árat kijavítottunk, a biztosítás összegét elhagytuk.
