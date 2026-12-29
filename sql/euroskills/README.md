# EuroSkills 2018: a szakmák versenye

**Középhaladó feladat: egy szakmai Európa-bajnokság eredményei, feltételes megszámolással és részt nem vevő országokkal.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

2018-ban Budapesten rendezték az EuroSkillst, a fiatal szakemberek Európa-bajnokságát. Szakácsok, hegesztők, webfejlesztők és még harminc szakma versenyzői mérték össze a tudásukat. Aki legalább 700 pontot ért el, az érmet vagy kiválósági érmet kapott.

## A forrásfájl

### MariaDB-ben

A [`euroskills.mariadb.sql`](euroskills.mariadb.sql) `UTF-8` kódolású szkript: létrehozza az `euroskills` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`euroskills.tsql.sql`](euroskills.tsql.sql) `UTF-8` kódolású szkript: létrehozza az `euroskills` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `euroskills.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`euroskills.sqlite.sql`](euroskills.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`skills`**: a szakmák (37 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szakma neve |

**`countries`**: az országok; nem mindegyik indított versenyzőt (42 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az ország neve |

**`competitors`**: a versenyzők, név nélkül (500 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `skill_id` | a szakma azonosítója, idegen kulcs a `skills` táblára |
| `country_id` | az ország azonosítója, idegen kulcs a `countries` táblára |
| `points` | az elért pontszám |

A versenyzők nevét elhagytuk. Néhány szakmában párban versenyeztek: ott a pár mindkét tagjának külön sora van, azonos pontszámmal.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Hány versenyző ért el **legalább 700** pontot? |
| 3. | Hány ország indított **legalább egy** versenyzőt? |
| 4. | Mely országok **nem indítottak** versenyzőt? Az ország azonosítója szerint rendezd! |
| 5. | Mely szakmákban indult **20-nál több** versenyző? A szakmát és a versenyzők számát írd ki, a legtöbbel kezdve! |
| 6. | Melyik volt a verseny **három legjobb** eredménye? Az országot, a szakmát és a pontszámot írd ki! |
| 7. | Milyen eredményt értek el a **magyar** versenyzők? A szakmát és a pontszámot írd ki, a legjobbal kezdve, azonos pontszámnál a szakma azonosítója szerint! |
| 8. | **Országonként** a versenyzők hány százaléka ért el legalább 700 pontot? Az ország nevét, a versenyzők számát és a százalékot írd ki egy tizedesjegyre kerekítve! Csak a **legalább 20** versenyzőt indító országok kellenek, a legjobb aránnyal kezdve. |
| \* | Szorgalmi: mely szakmákat nyerte **magyar** versenyző, vagyis hol ő érte el a szakma legmagasabb pontszámát? A szakmát és a pontszámot írd ki, a legtöbb ponttal kezdve! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.
- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.

## Minta a kimenethez

**2. feladat**

| medals |
|---:|
| 265 |

**3. feladat**

| countries |
|---:|
| 28 |

**4. feladat** (14 sorból az első 5)

| name |
|---|
| Bosznia-Hercegovina |
| Bulgária |
| Fehéroroszország |
| Csehország |
| Görögország |

**5. feladat**

| skill | competitors |
|---|---:|
| Informatikai rendszerüzemeltető | 30 |
| Mechatronika | 28 |
| Ruhaipari technikus | 24 |
| Szakács | 23 |
| Kertépítő | 22 |
| Fodrász | 21 |

**6. feladat**

| country | skill | points |
|---|---|---:|
| Svájc | Villanyszerelő | 796 |
| Oroszország | Dekoratőr, kirakattervező | 771 |
| Oroszország | Grafikus | 769 |

**7. feladat** (30 sorból az első 8)

| skill | points |
|---|---:|
| Villanyszerelő | 748 |
| Informatikai rendszerüzemeltető | 733 |
| Informatikai rendszerüzemeltető | 733 |
| Festő, díszítőfestő | 731 |
| Épületasztalos | 728 |
| Mechatronika | 725 |
| Mechatronika | 725 |
| Webfejlesztő | 723 |

**8. feladat**

| country | competitors | medal_percent |
|---|---:|---:|
| Franciaország | 27 | 88.9 |
| Ausztria | 37 | 83.8 |
| Oroszország | 43 | 79.1 |
| Németország | 22 | 72.7 |
| Magyarország | 30 | 63.3 |
| Egyesült Királyság | 22 | 59.1 |
| Belgium | 26 | 53.8 |
| Hollandia | 29 | 48.3 |
| Finnország | 25 | 44.0 |
| Spanyolország | 25 | 28.0 |
| Svédország | 30 | 23.3 |
| Kazahsztán | 24 | 4.2 |

**Szorgalmi**

| skill | points |
|---|---:|
| Épületasztalos | 728 |
| Mechatronika | 725 |
| Mechatronika | 725 |
| Bútorasztalos | 720 |

## Forrás

A 2019. májusi középszintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_kozep/k_infoism_19maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók, a versenyzők nevét elhagytuk.
