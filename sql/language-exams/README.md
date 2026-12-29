# Nyelvvizsgák

**Vizsgaszintű feladat: egy nyelviskola negyedéves vizsgái, betelt időpontokkal, szabad helyekkel és dátumidő típussal.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy nyelviskola három hónap alatt 43 vizsgát szervezett, és 840 jelentkezést fogadott. Egy vizsgára legfeljebb **25 ember** fér be. A szervezők tudni szeretnék, melyik vizsga telt be, és hol lett volna még hely.

## A forrásfájl

### MariaDB-ben

A [`language-exams.mariadb.sql`](language-exams.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `language_exams` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`language-exams.tsql.sql`](language-exams.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `language_exams` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `language_exams.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`language-exams.sqlite.sql`](language-exams.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`languages`**: a nyelvek (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a nyelv neve |

**`exams`**: a vizsgák (43 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `starts_at` | a vizsga kezdete (dátum és idő) |
| `language_id` | a nyelv azonosítója, idegen kulcs a `languages` táblára |
| `level` | a szint: `B1`, `B2` vagy `C1` |

**`registrations`**: a jelentkezések (840 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a jelentkező neve; lehetnek azonos nevűek |
| `phone` | a telefonszám, szövegként |
| `birth_year` | a születés éve |
| `exam_id` | a vizsga azonosítója, idegen kulcs az `exams` táblára |

A jelentkezők és a telefonszámok kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A 9-es azonosítójú jelentkező, **Dobos Zita** telefonszáma `30784613`-ra változott. Az azonosítója alapján módosítsd! |
| 3. | Jövőre **holland** nyelvből is lesz vizsga. Vedd fel a nyelvet! |
| 4. | Hány éves lett 2018-ban a **legfiatalabb** és a **legidősebb** jelentkező? |
| 5. | Mely nyelvekből **nem volt** egyetlen vizsga sem? Az azonosító szerint rendezd! |
| 6. | Mely vizsgák **teltek be**? A kezdést, a nyelvet és a szintet írd ki, a legkésőbbivel kezdve! |
| 7. | **Nyelvenként és szintenként** hány vizsga volt, és hányan jelentkeztek? A legtöbb jelentkezővel kezdd! |
| 8. | **Havonta** hány százalékban teltek meg a vizsgák? A hónap sorszámát, a vizsgák számát és a jelentkezések arányát írd ki az összes helyhez képest, egy tizedesjegyre kerekítve, a hónapok sorrendjében! |
| \* | Szorgalmi: melyik volt **nyelvenként** a legnépszerűbb vizsga? A nyelvet, a kezdést, a szintet és a jelentkezők számát írd ki, a legtöbb jelentkezővel kezdve, azonos létszámnál az időpont szerint! Ha egy nyelvből több vizsga is holtversenyben áll az élen, mindegyik jelenjen meg. |

## Segítség

### MariaDB-ben

- Hónap a dátumból: `MONTH(d)`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Hónap a dátumból: `MONTH(d)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

### SQLite-ban

- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| youngest | oldest |
|---:|---:|
| 17 | 57 |

**5. feladat**

| language |
|---|
| orosz |
| holland |

**6. feladat**

| starts_at | language | level |
|---|---|---|
| 2018-03-26 15:00:00 | német | C1 |
| 2018-03-05 15:00:00 | angol | C1 |
| 2018-02-24 10:00:00 | német | B2 |
| 2018-02-07 15:00:00 | német | B2 |
| 2018-01-24 15:00:00 | német | B2 |

**7. feladat**

| language | level | exams | registrations |
|---|---|---:|---:|
| angol | B2 | 10 | 198 |
| német | B2 | 9 | 181 |
| angol | C1 | 6 | 121 |
| német | C1 | 6 | 116 |
| olasz | B1 | 3 | 59 |
| spanyol | B1 | 3 | 55 |
| francia | B1 | 3 | 54 |
| lengyel | B1 | 2 | 40 |
| német | B1 | 1 | 16 |

**8. feladat**

| month | exams | filled_percent |
|---:|---:|---:|
| 1 | 15 | 73.9 |
| 2 | 14 | 80.3 |
| 3 | 14 | 80.6 |

**Szorgalmi**

| language | starts_at | level | registrations |
|---|---|---|---:|
| német | 2018-01-24 15:00:00 | B2 | 25 |
| német | 2018-02-07 15:00:00 | B2 | 25 |
| német | 2018-02-24 10:00:00 | B2 | 25 |
| angol | 2018-03-05 15:00:00 | C1 | 25 |
| német | 2018-03-26 15:00:00 | C1 | 25 |
| lengyel | 2018-03-02 15:00:00 | B1 | 23 |
| olasz | 2018-03-16 15:00:00 | B1 | 23 |
| spanyol | 2018-03-23 15:00:00 | B1 | 21 |
| francia | 2018-02-09 15:00:00 | B1 | 20 |

> Ha egy vizsgához több jelentkezés tartozik, az összekapcsolás után a vizsga is többször szerepel. A `COUNT(DISTINCT e.id)` a vizsgákat, a `COUNT(*)` a jelentkezéseket számolja.

## Forrás

A 2018. májusi emelt szintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_emelt/e_infoism_18maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
