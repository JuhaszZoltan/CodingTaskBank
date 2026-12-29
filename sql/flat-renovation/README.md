# Lakásfelújítás

**Kezdő feladat: egy adatbázis és egyetlen tábla létrehozása, majd szűrés, számított oszlop és csoportosítás SQL-ben.** Ajánlott idő: 45 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy család új padlót tesz az egész lakásba. Felmérték a helyiségeket, kiválasztották a burkolatokat, és most azt szeretnék tudni, miből mennyit vegyenek, és mennyibe fog kerülni. Készíts hozzá adatbázist, és válaszolj a kérdéseikre!

## A forrásfájl

A szkript `UTF-8` kódolású, és **csak az adatokat** tartalmazza: tíz helyiséget tölt a `renovation` adatbázis `rooms` táblájába. Az adatbázist és a táblát neked kell létrehoznod, pontosan ezekkel a nevekkel.

### MariaDB-ben

A fájl neve: [`rooms-data.mariadb.sql`](rooms-data.mariadb.sql).

### T-SQL-ben

A fájl neve: [`rooms-data.tsql.sql`](rooms-data.tsql.sql). LocalDB-n is fut.

### SQLite-ban

A fájl neve: [`rooms-data.sqlite.sql`](rooms-data.sqlite.sql). Itt egy fájl egy adatbázis: a `renovation.db` fájlban futtasd.

## Az adatbázis

A `rooms` tábla oszlopai:

| oszlop | jelentése | követelmény |
|---|---|---|
| `id` | azonosító | elsődleges kulcs, magától növekszik |
| `name` | a helyiség neve | legfeljebb 30 karakter, kötelező, nem ismétlődhet |
| `flooring` | a burkolat típusa | legfeljebb 30 karakter, kötelező |
| `is_diagonal` | átlósan rakják-e le | logikai, kötelező, alapértéke hamis |
| `length_m`, `width_m` | a helyiség hossza és szélessége méterben | egy tizedesjegy, kötelező |
| `price_per_m2` | 1 m² burkolat ára forintban | egész szám, kötelező |
| `discount_percent` | az árengedmény százaléka | egész szám, kötelező, alapértéke 0 |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 7. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre a `renovation` adatbázist úgy, hogy az ékezetes betűket is helyesen tárolja és rendezze! A módját a Segítségben találod. |
| 2. | Hozd létre a `rooms` táblát a fenti leírás szerint! |
| 3. | Futtasd le a `rooms-data` szkriptet, és egy lekérdezéssel ellenőrizd, hogy tíz sor van a táblában! |
| 4. | Mely helyiségekbe kerül `greslap`? A nevüket írd ki, az azonosító szerint rendezve! |
| 5. | Hány olyan helyiség van, amelynek a hossza **vagy** a szélessége nagyobb 4 méternél? |
| 6. | Írd ki minden helyiség nevét és alapterületét, a legnagyobbal kezdve! |
| 7. | A bolt a laminált padlóra 12 százalék engedményt ad. Módosítsd **egyetlen utasítással** az összes érintett sort! |
| 8. | **Burkolattípusonként** hány helyiség van, és mennyi az összes alapterületük? A legnagyobb területtel kezdd! |
| 9. | Az átlósan lerakott burkolatból a vágási veszteség miatt **15 százalékkal többet** kell venni, és csak egész négyzetmétert lehet vásárolni, ezért a mennyiséget **felfelé** kell kerekíteni. Írd ki az átlósan burkolt helyiségek nevét, a szükséges mennyiséget és az engedménnyel csökkentett árat egész forintra kerekítve, az azonosító szerint rendezve! |
| \* | Szorgalmi: mennyibe kerül az egész lakás burkolata? Ahol nem átlósan raknak, ott 5 százalék ráhagyással számolj, és ott is egész négyzetméterre kerekíts felfelé! |

## Segítség

### MariaDB-ben

- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.
- Felfelé kerekítés: `CEILING(x)`.
- Feltételes érték: `CASE WHEN … THEN … ELSE … END`, röviden `IF(feltétel, a, b)`.
- Adatbázis magyar rendezéssel: `CREATE DATABASE renovation CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;`
- Magától növekvő kulcs: `INT AUTO_INCREMENT PRIMARY KEY`.
- Szöveg: `VARCHAR(30)`, logikai érték: `BOOLEAN`.
- Pontos tizedestört: `DECIMAL(4, 1)`. Ha a 6. feladatban `23.51999853…` alakú számokat kapsz, `FLOAT` típust adtál.

### T-SQL-ben

- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.
- Felfelé kerekítés: `CEILING(x)`.
- Feltételes érték: `CASE WHEN … THEN … ELSE … END`, röviden `IIF(feltétel, a, b)`.
- Adatbázis magyar rendezéssel: `CREATE DATABASE renovation COLLATE Hungarian_CI_AS;`
- Magától növekvő kulcs: `INT IDENTITY(1,1) PRIMARY KEY`.
- Szöveg ékezetekkel: `NVARCHAR(30)`, logikai érték: `BIT`.
- Pontos tizedestört: `DECIMAL(4, 1)`. A `FLOAT` és a `REAL` csak közelítő értéket tárol.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.
- Felfelé kerekítés: `CEIL(x)`.
- Feltételes érték: `CASE WHEN … THEN … ELSE … END`, röviden `IIF(feltétel, a, b)`.
- Adatbázis: hozz létre egy üres `renovation.db` fájlt, és nyisd meg. A szöveg mindig `UTF-8`, magyar ábécérend viszont nincs beépítve.
- Magától növekvő kulcs: `INTEGER PRIMARY KEY`.
- Szöveg: `TEXT`. A hosszát nem korlátozza, ehhez `CHECK (LENGTH(name) <= 30)` kell. Logikai érték: `INTEGER`, 0 vagy 1.
- Tizedestört: `REAL`. Pontos tizedestört típus nincs, ezért a végeredményt szükség esetén kerekítsd.

## Minta a kimenethez

**3. feladat**

| rooms |
|---:|
| 10 |

**4. feladat**

| name |
|---|
| Konyha |
| Étkező |
| Fürdőszoba |
| Előszoba |

**5. feladat**

| large_rooms |
|---:|
| 4 |

**6. feladat** (10 sorból az első 4)

| name | area_m2 |
|---|---:|
| Nappali | 23.52 |
| Háló | 14.35 |
| Gyerekszoba | 12.16 |
| Konyha | 10.08 |

**7. feladat:** az utasítás 2 sort érint.

**8. feladat**

| flooring | rooms | total_area_m2 |
|---|---:|---:|
| szalagparketta | 2 | 37.87 |
| greslap | 4 | 32.18 |
| laminált padló | 2 | 22.02 |
| járólap | 2 | 7.62 |

**9. feladat**

| name | needed_m2 | cost |
|---|---:|---:|
| Nappali | 28 | 226548 |
| Konyha | 12 | 74358 |
| Étkező | 11 | 68162 |

**Szorgalmi**

| total_cost |
|---:|
| 760890 |

## Forrás

Az ötlet a 2015. májusi középszintű informatikai alapismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2015tavasz_kozep/k_infoism_15maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
