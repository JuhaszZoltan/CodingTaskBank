# Kockaverseny

**Középhaladó feladat: egy rosszul tervezett tábla átalakítása, az öt azonos szerepű oszlopból öt sor lesz.** Ajánlott idő: 60 perc.

Egy kockakirakó versenyen mindenki ötször próbálkozhatott. Aki az adatbázist készítette, az öt időt **öt külön oszlopba** tette. Elsőre logikusnak tűnik, de próbáld csak megkérdezni, ki volt a leggyorsabb: mind az öt oszlopot végig kellene nézned, és ha jövőre hat kísérlet lesz, minden lekérdezést át kell írni. Alakítsd át a táblát, és utána a kérdések maguktól egyszerűek lesznek!

## A forrásfájl

A [`cube-contest.sql`](cube-contest.sql) `UTF-8` kódolású szkript. Létrehozza a `cube_contest` adatbázist, benne a három táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindent töröl, és elölről kezdheted.

**`countries`**: az országok

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | az ország neve |

**`competitors`**: a versenyzők

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a versenyző neve |
| `country_id` | az ország azonosítója, idegen kulcs a `countries` táblára |
| `birth_year` | a születési év |

**`results`**: az eredmények, versenyzőnként egy sor; **ezt alakítod át**

| oszlop | jelentése |
|---|---|
| `competitor_id` | a versenyző azonosítója, elsődleges és idegen kulcs |
| `time1` … `time5` | az öt kísérlet ideje másodpercben, két tizedesjeggyel; **`NULL`, ha a kísérlet nem sikerült** |

Az új táblában egy sor **egy kísérlet** legyen. Ugyanaz az adat a két formában:

| competitor_id | time1 | time2 | time3 | … |
|---:|---:|---:|---:|---|
| 1 | 10.62 | 9.25 | 9.00 | … |
| 3 | 13.55 | 14.57 | NULL | … |

| competitor_id | attempt | seconds |
|---:|---:|---:|
| 1 | 1 | 10.62 |
| 1 | 2 | 9.25 |
| 1 | 3 | 9.00 |
| … | … | … |

A versenyzők és az eredmények kitaláltak.

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 4. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 4. feladattól kezdve csak az **új** `solves` táblát használd, a régi `results` táblát ne!

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a szkriptet, és nézd meg a `results` tábla 12 sorát! |
| 2. | Hozd létre a `solves` táblát! Oszlopai: `competitor_id` (idegen kulcs a versenyzőkre), `attempt` (a kísérlet sorszáma, csak 1 és 5 közötti szám lehet), `seconds` (az idő **pontosan tárolva**, két tizedesjeggyel; `NULL` is lehet). Az elsődleges kulcs a `competitor_id` és az `attempt` együtt. |
| 3. | Töltsd át az adatokat a `results` táblából! Egy oszlop áttöltése így néz ki: `INSERT INTO solves (competitor_id, attempt, seconds) SELECT competitor_id, 1, time1 FROM results;` Írd meg a többit is, a sikertelen kísérletekkel együtt! |
| 4. | Ellenőrizd az áttöltést egyetlen lekérdezéssel: hány kísérlet volt összesen, hány sikerült, és hány nem? |
| 5. | Melyik volt a verseny **három leggyorsabb** kirakása? A versenyző nevét, az országát, a kísérlet sorszámát és az időt írd ki! |
| 6. | **Versenyzőnként** mennyi volt a legjobb idő, és hány kísérlet sikerült? A leggyorsabbal kezdd! |
| 7. | **Országonként** hány versenyző indult, és mennyi volt a sikeres kísérleteik átlagideje két tizedesjegyre kerekítve? A legjobb átlaggal kezdd! |
| 8. | Minden adat megvan az új táblában, a régire nincs többé szükség: töröld a `results` táblát! |
| \* | Szorgalmi: a verseny végeredménye úgy számolódik, hogy az öt idő közül a legjobb és a legrosszabb kiesik, és a maradék **három átlaga** számít. Számold ki két tizedesjegyre kerekítve azoknál, akiknek **mind az öt** kísérlete sikerült, a legjobbal kezdve! |

## Minta a kimenethez

**4. feladat**

| solves | successful | failed |
|---:|---:|---:|
| 60 | 52 | 8 |

**5. feladat**

| name | country | attempt | seconds |
|---|---|---:|---:|
| Jakub Nowicki | Lengyelország | 1 | 8.10 |
| Jakub Nowicki | Lengyelország | 5 | 8.13 |
| Szalai Botond | Magyarország | 5 | 8.63 |

**6. feladat** (az első öt sor a 12-ből)

| name | best | successful |
|---|---:|---:|
| Jakub Nowicki | 8.10 | 5 |
| Szalai Botond | 8.63 | 5 |
| Marko Perić | 8.95 | 4 |
| Somogyi Dániel | 9.32 | 5 |
| Theresa Gruber | 10.32 | 5 |

**7. feladat**

| country | competitors | average |
|---|---:|---:|
| Lengyelország | 2 | 10.96 |
| Magyarország | 4 | 11.68 |
| Szlovákia | 2 | 11.82 |
| Horvátország | 2 | 12.10 |
| Ausztria | 2 | 13.21 |

**Szorgalmi**

| name | final_average |
|---|---:|
| Jakub Nowicki | 9.05 |
| Szalai Botond | 9.62 |
| Somogyi Dániel | 10.26 |
| Theresa Gruber | 11.49 |
| Petra Sloboda | 11.55 |
| Tóth Hanna | 13.86 |
| Lukas Reiter | 15.05 |

> Ha a 4. feladatban a sikertelen kísérletek száma 0, vagy az összes kísérlet nem 60, az áttöltésnél maradt ki valami. Ha a 7. feladatban a versenyzők száma a valódi szám ötszöröse, gondolj arra, hogy egy versenyző a `solves` táblában öt sorban szerepel.

## Forrás

Az ötlet a 2023. októberi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_kozep/k_infoism_23okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
