# Gitárosok és zenekarok

**Középhaladó feladat: kapcsolótábla létrehozása összetett kulccsal, majd lekérdezések három táblából.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy zenekarban több gitáros is játszhat, és egy gitáros élete során több zenekarban is megfordulhat. Ez **több-több kapcsolat**, ezért a zenekarok és a gitárosok táblája mellé egy harmadikra is szükség van. Ezt neked kell elkészítened.

## A forrásfájlok

Két `UTF-8` kódolású szkript van. A `guitar-bands` létrehozza a `guitar_bands` adatbázist, benne a `bands` és a `guitarists` táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindent töröl, és elölről kezdheted. A `band-members` **csak adatokat** tartalmaz a `band_members` kapcsolótáblához. Akkor futtasd, amikor a táblát már létrehoztad.

### MariaDB-ben

[`guitar-bands.mariadb.sql`](guitar-bands.mariadb.sql) és [`band-members.mariadb.sql`](band-members.mariadb.sql)

### T-SQL-ben

[`guitar-bands.tsql.sql`](guitar-bands.tsql.sql) és [`band-members.tsql.sql`](band-members.tsql.sql). LocalDB-n is futnak.

### SQLite-ban

[`guitar-bands.sqlite.sql`](guitar-bands.sqlite.sql) és [`band-members.sqlite.sql`](band-members.sqlite.sql). Itt egy fájl egy adatbázis: hozz létre egy üres `guitar_bands.db` fájlt, és abban futtasd mindkettőt.

## Az adatbázis

**`bands`**: a zenekarok (10 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a zenekar neve |
| `founded_year` | az alapítás éve |
| `genre` | a stílusa |

**`guitarists`**: a gitárosok (14 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a gitáros neve |
| `nationality` | a nemzetisége, vagy `NULL`, ha nem ismert |
| `birth_year` | a születési éve |

**`band_members`**: ki melyik zenekarban játszott; **ezt te hozod létre**

| oszlop | jelentése | követelmény |
|---|---|---|
| `band_id` | a zenekar azonosítója | egész szám, kötelező, idegen kulcs |
| `guitarist_id` | a gitáros azonosítója | egész szám, kötelező, idegen kulcs |
| `joined_year` | a belépés éve | egész szám, kötelező |
| `left_year` | a kilépés éve | egész szám, vagy `NULL`, ha még most is tag |

Az elsődleges kulcs a `band_id` és a `guitarist_id` **együtt**. A zenekarok és a zenészek kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a `guitar-bands` szkriptet, és ellenőrizd, hogy 10 zenekar és 14 gitáros van az adatbázisban! |
| 2. | Hozd létre a `band_members` kapcsolótáblát az összetett elsődleges kulccsal és a két idegen kulccsal! |
| 3. | Futtasd le a `band-members` szkriptet, és ellenőrizd, hogy 22 sor került a táblába! |
| 4. | Próbáld ki, védik-e a kulcsok az adatokat! Írj két `INSERT` utasítást: az egyik az 1-es zenekarba **másodszor** is felveszi az 1-es gitárost, a másik a nem létező **99-es** zenekarba vesz fel valakit. Mindkettőnek hibát kell adnia. A hibaüzenetet másold megjegyzésbe az utasítás alá, az utasítást pedig tedd szintén megjegyzésbe! |
| 5. | Milyen nemzetiségű gitárosok vannak, és hányan? Az ismeretlen ne jelenjen meg! A nemzetiség neve szerint rendezd! |
| 6. | Mely zenekarok neve áll **legalább három szóból**? A zenekar azonosítója szerint rendezd! |
| 7. | Kik gitároztak az `Esti Villamos` zenekarban, és mettől meddig? A belépés éve szerint rendezd, azonos évnél a gitáros azonosítója szerint! |
| 8. | Kik játszottak **legalább két** zenekarban? A nevüket és a zenekarok számát írd ki, a legtöbbel kezdve, azonos számnál a gitáros azonosítója szerint! |
| 9. | **Zenekaronként** hány gitáros szerepel az adatbázisban? Az a zenekar is jelenjen meg, amelyikhez **egy sem** tartozik! A legkisebb számmal kezdd, azonos számnál a zenekar azonosítója szerint rendezz! |
| \* | Szorgalmi: mely zenekaroknak nincs **jelenleg** gitárosa, mert mindenki kilépett, vagy soha nem is volt? A zenekar azonosítója szerint rendezd! |

## Segítség

### MariaDB-ben

- Az idegen kulcsok mindig működnek.

### T-SQL-ben

- Az idegen kulcsok mindig működnek.

### SQLite-ban

- Az idegen kulcsokat kapcsolatonként be kell kapcsolni: `PRAGMA foreign_keys = ON;`. A szkript megteszi, de ha újra megnyitod a fájlt, neked kell.

## A 4. feladat hibaüzenetei

Az üzenet szövege hosszabb is lehet, a lényegének kell egyeznie.

### MariaDB-ben

```plaintext
ERROR 1062: Duplicate entry '1-1' for key 'PRIMARY'
ERROR 1452: Cannot add or update a child row: a foreign key constraint fails
```

### T-SQL-ben

```plaintext
Msg 2627: Violation of PRIMARY KEY constraint …
Msg 547: The INSERT statement conflicted with the FOREIGN KEY constraint …
```

### SQLite-ban

```plaintext
Error: UNIQUE constraint failed: band_members.band_id, band_members.guitarist_id
Error: FOREIGN KEY constraint failed
```

## Minta a kimenethez

**5. feladat**

| nationality | guitarists |
|---|---:|
| cseh | 1 |
| lengyel | 1 |
| magyar | 6 |
| osztrák | 2 |
| román | 1 |
| szlovák | 1 |

**6. feladat**

| name |
|---|
| Kóbor Macskák Klubja |
| Lassú Víz Partot Mos |
| Északi Fény Zenekar |

**7. feladat**

| name | joined_year | left_year |
|---|---:|---:|
| Bodnár Ákos | 1998 | NULL |
| Vadas Miklós | 1998 | 2006 |
| Kelemen Réka | 2007 | NULL |

**8. feladat**

| name | bands |
|---|---:|
| Vadas Miklós | 3 |
| Bodnár Ákos | 2 |
| Kelemen Réka | 2 |
| Tomáš Dvorský | 2 |
| Marek Zielski | 2 |
| Hegedűs Bálint | 2 |
| Pavel Krajčí | 2 |
| Bíró Levente | 2 |
| Franz Eder | 2 |

**9. feladat** (10 sorból az első 3)

| name | guitarists |
|---|---:|
| Porcelán | 0 |
| Zajszint | 2 |
| Hetedik Emelet | 2 |

**Szorgalmi**

| name |
|---|
| Porcelán |
| Rozsdás Húrok |
| Tranzit |

> Ha a 9. feladatban a gitáros nélküli zenekar mellett 1 áll 0 helyett, gondold végig, mit számol a `COUNT(*)`, és mit a `COUNT(oszlop)`!

## Forrás

Az ötlet a 2024. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_kozep/k_infoism_24maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
