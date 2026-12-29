# Kettlebell-edzőterem

**Haladó feladat: egy edzőterem bérletei és eszközkölcsönzései, két tábla összevetésével és allekérdezésekkel.** Ajánlott idő: 90 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A kettlebell füles vassúly, amellyel otthon is lehet edzeni. Ez az edzőterem ezért nemcsak havibérletet ad el, hanem az eszközeit is kölcsönzi. A visszahozatalt sokszor elfelejtik rögzíteni, és az is kérdés, bérlet nélkül kölcsönöz-e valaki.

## A forrásfájl

### MariaDB-ben

A [`kettlebell-gym.mariadb.sql`](kettlebell-gym.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `kettlebell_gym` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`kettlebell-gym.tsql.sql`](kettlebell-gym.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `kettlebell_gym` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `kettlebell_gym.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`kettlebell-gym.sqlite.sql`](kettlebell-gym.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`categories`**: az eszközök kategóriái (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a kategória neve |

**`equipment`**: az eszközök, darabonként (83 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az eszköz neve |
| `weight` | a tömeg kilogrammban |
| `category_id` | a kategória azonosítója, idegen kulcs a `categories` táblára |

**`members`**: a vendégek (148 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a vendég neve |

**`passes`**: a 2021-es havibérletek (755 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `member_id` | a vendég azonosítója, idegen kulcs a `members` táblára |
| `month` | melyik hónapra szól, 1-től 12-ig |
| `price` | a bérlet ára forintban |

**`loans`**: a 2021-es kölcsönzések (3664 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `member_id` | a vendég azonosítója, idegen kulcs a `members` táblára |
| `equipment_id` | az eszköz azonosítója, idegen kulcs az `equipment` táblára |
| `loaned_on` | a kölcsönzés napja |
| `days` | hány napra vitte el |
| `returned` | rögzítették-e, hogy visszahozta (logikai) |

Az adatok kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `Vasgolyó` kategória neve legyen `Fém kettlebell`! |
| 3. | Az edzőpadoknál a tömeg helyén **-1** áll, mert nem mérték meg őket. Az ismeretlen értéket ne számmal jelöld: írd át `NULL`-ra! |
| 4. | **Kategóriánként** hány eszköz van, mennyi a legnagyobb és az átlagos tömeg? Az átlagot egy tizedesjegyre kerekítsd! A legtöbb eszközzel kezdd, azonos számnál a kategória azonosítója szerint rendezz! |
| 5. | Mely hónapokban volt a bérletekből **350 000 forintnál nagyobb** bevétel? A hónapot, a bérletek számát és a bevételt írd ki, a legnagyobbal kezdve! |
| 6. | Melyik **öt eszköz** volt összesen a legtöbb napra kikölcsönözve? Az eszközt, a kategóriáját és a napok számát írd ki! |
| 7. | Kik vittek el **december 20-án vagy később** olyan eszközt, amelynek a visszahozatalát nem rögzítették, és **legalább 24 kilós**? A nevet, az eszközt és a kölcsönzés napját írd ki, időrendben, azon belül a kölcsönzés azonosítója szerint! |
| 8. | **Havonta** a kölcsönzések hány százaléka történt **bérlet nélkül**? Akkor számít annak, ha a vendégnek abban a hónapban nem volt bérlete. A hónapot, a kölcsönzések számát és a százalékot írd ki egy tizedesjegyre kerekítve, a hónapok sorrendjében! |
| \* | Szorgalmi: kik azok, akiknek **legalább nyolc** hónapra volt bérletük, és a bérletre fizetett összegük is **nagyobb az átlagosnál**? Az átlagot az összes bérletet vásárló vendégre számold! A nevet, a hónapok számát és az összeget írd ki, a legnagyobb összeggel kezdve, azonos összegnél a vendég azonosítója szerint! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `MONTH(d)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Hónap a dátumból: `MONTH(d)`.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 3 sort érint.

**4. feladat**

| category | items | heaviest | average_weight |
|---|---:|---:|---:|
| Verseny kettlebell | 21 | 32 | 18.2 |
| Súlytárcsa | 19 | 15 | 10.0 |
| Fém kettlebell | 17 | 32 | 17.4 |
| Egykezes súlyzó | 10 | 16 | 9.3 |
| Gumis kettlebell | 7 | 20 | 11.7 |
| Rúd | 6 | 20 | 20.0 |
| Edzőpad | 3 | NULL | NULL |

**5. feladat**

| month | passes | income |
|---:|---:|---:|
| 4 | 75 | 412500 |
| 8 | 68 | 398000 |
| 2 | 69 | 385500 |
| 6 | 69 | 381500 |
| 9 | 64 | 364000 |
| 12 | 66 | 355000 |
| 10 | 65 | 351500 |

**6. feladat**

| equipment | category | days |
|---|---|---:|
| Strongfist kicsi 2 | Súlytárcsa | 248 |
| Vinyl lila | Gumis kettlebell | 240 |
| Egykezes kicsi 2 | Egykezes súlyzó | 233 |
| Strongfist közepes 6 | Súlytárcsa | 231 |
| Vinyl rózsaszín 3 | Gumis kettlebell | 230 |

**7. feladat**

| member | equipment | loaned_on |
|---|---|---|
| Biró Alex | Girja piros 1 | 2021-12-20 |
| Nagy Hanna | Girja zöld 3 | 2021-12-20 |
| Szalai Attila | Girja piros 1 | 2021-12-20 |
| Farkas Olivér | Girja zöld 3 | 2021-12-21 |
| László István | Girja piros 1 | 2021-12-22 |
| Fodor Liza | Girja zöld 3 | 2021-12-22 |
| Török Benedek | Sima narancs | 2021-12-22 |
| Kozma Vilmos | Girja zöld 1 | 2021-12-23 |
| Bogdán Panna | Girja piros 4 | 2021-12-24 |
| Magyar Barnabás | Sima narancs | 2021-12-25 |
| Fodor Liza | Girja zöld 3 | 2021-12-26 |
| Szekeres Vendel | Girja piros 3 | 2021-12-27 |
| Boros Zsolt | Sima piros | 2021-12-29 |
| Pintér Dorka | Sima zöld 1 | 2021-12-30 |

**8. feladat**

| month | loans | without_pass_percent |
|---:|---:|---:|
| 1 | 149 | 56.4 |
| 2 | 301 | 52.8 |
| 3 | 315 | 65.7 |
| 4 | 298 | 47.7 |
| 5 | 317 | 65.3 |
| 6 | 306 | 52.6 |
| 7 | 300 | 64.7 |
| 8 | 307 | 53.4 |
| 9 | 300 | 52.3 |
| 10 | 282 | 60.6 |
| 11 | 305 | 60.3 |
| 12 | 484 | 52.5 |

**Szorgalmi**

| member | months | paid |
|---|---:|---:|
| Lakatos Botond | 9 | 57500 |
| Kiss Ádám | 9 | 55500 |
| Mészáros Balázs | 10 | 55000 |
| Boros Szófia | 9 | 51500 |
| Márton Brájen | 8 | 50000 |
| Magyar Barnabás | 8 | 48000 |
| Bálint Mihály | 9 | 45500 |
| Nemes Dénes | 9 | 45500 |
| Biró Alex | 8 | 44000 |
| Nagy Hanna | 8 | 44000 |
| Vincze Róbert | 8 | 40000 |
| Fábián Tibor | 8 | 38000 |
| Fekete Gréta | 8 | 38000 |

> A `LEFT JOIN` feltétele több részből is állhat: a vendégnek és a hónapnak is egyeznie kell. Ahol nincs pár, ott a `passes` oszlopai `NULL`-ok.

## Forrás

A 2021. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_emelt/e_infoism_21maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; néhány elírást kijavítottunk.
