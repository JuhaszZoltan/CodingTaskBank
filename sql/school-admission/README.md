# Felvételi rangsor

**Haladó feladat: egy középiskola felvételi pontjai, számított összpontszámmal, rangsorral és ablakfüggvénnyel.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy technikumba 120 diák jelentkezett négy osztályba. A sorrendet pontszám dönti el: az általános iskolából hozott pont **kétszerese**, ehhez jön a központi felvételi magyar- és matematikapontja. Készítsd el a rangsorokat!

## A forrásfájl

### MariaDB-ben

A [`school-admission.mariadb.sql`](school-admission.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `school_admission` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`school-admission.tsql.sql`](school-admission.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `school_admission` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `school_admission.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`school-admission.sqlite.sql`](school-admission.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`courses`**: az induló osztályok (4 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `sector` | az ágazat neve |
| `has_language_year` | van-e nyelvi előkészítő éve (logikai) |

**`applicants`**: a jelentkezők (120 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a jelentkező neve; lehetnek azonos nevűek |
| `school_points` | az általános iskolából hozott pont, legfeljebb 50 |
| `hungarian` | a központi felvételi magyarpontja, legfeljebb 50 |
| `maths` | a központi felvételi matematikapontja, legfeljebb 50 |

**`applications`**: ki melyik osztályba jelentkezett (kapcsolótábla) (120 sor)

| oszlop | jelentése |
|---|---|
| `applicant_id` | a jelentkező azonosítója, idegen kulcs az `applicants` táblára |
| `course_id` | az osztály azonosítója, idegen kulcs a `courses` táblára |
| `priority` | a jelentkező hányadik helyen jelölte meg ezt az osztályt |

Az elsődleges kulcs az `applicant_id` és a `course_id` együtt.

A jelentkezők és a pontjaik kitaláltak. **Összpontszám**: `2 * school_points + hungarian + maths`, legfeljebb 200.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | **Nagy Vince** (azonosítója 87) magyarpontját rosszul rögzítették: 35 helyett **43**. Az azonosítója alapján javítsd, mert azonos nevű jelentkező is lehet! |
| 3. | Kik értek el a központi felvételin **mindkét** tárgyból 50 pontot? A nevüket és az összpontszámukat írd ki, a legjobbal kezdve! |
| 4. | **Osztályonként** hányan jelölték meg az osztályt az első, a második és a harmadik helyen? Az ágazatot, a nyelvi előkészítő meglétét és a három darabszámot írd ki, az osztály azonosítója szerint! |
| 5. | Csak a **nyelvi előkészítős** osztályokat nézve: ágazatonként hányan jelentkeztek **első helyen**, és mekkora a különbség a legjobb és a leggyengébb hozott pontjuk között? A legtöbb jelentkezővel kezdd! |
| 6. | Ki az első tíz a **nyelvi előkészítő nélküli informatika** osztály rangsorában? A nevet és az összpontszámot írd ki! Azonos pontszámnál a jobb matematikapont, utána a kisebb azonosító dönt. |
| 7. | **Ágazatonként** mennyi a jelentkezők átlagos magyar- és matematikapontja két tizedesjegyre kerekítve? Az ágazat neve szerint rendezd! |
| 8. | Kik értek el **több** pontot, mint az összes jelentkező átlagos összpontszáma, pedig a matematikapontjuk **30 alatt** van? A nevüket és az összpontszámukat írd ki, a legjobbal kezdve, azonos pontszámnál az azonosító szerint! |
| \* | Szorgalmi: ki az **első három** mind a négy osztály rangsorában? Az osztály azonosítóját, a helyezést, a nevet és az összpontszámot írd ki, osztályonként a helyezés, azon belül a jelentkező azonosítója szerint rendezve! Azonos pontszámhoz azonos helyezés jár, így egy osztályból háromnál többen is lehetnek. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: `WHERE x = TRUE`, röviden `WHERE x`.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Logikai oszlop (`BIT`): `WHERE x = 1`. `TRUE` kulcsszó nincs.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Az egész számok átlaga tizedestört: `AVG(x)`.
- Logikai oszlop: egész szám, 1 vagy 0. A `WHERE x = 1` mindig jó.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| name | total_points |
|---|---:|
| Bodnár Krisztián | 200 |
| Hegedüs Mária | 190 |
| Szilágyi Richárd | 180 |

**4. feladat**

| sector | has_language_year | first_place | second_place | third_place |
|---|---:|---:|---:|---:|
| elektronika | 1 | 12 | 12 | 6 |
| elektronika | 0 | 11 | 13 | 6 |
| informatika | 1 | 15 | 8 | 7 |
| informatika | 0 | 11 | 10 | 9 |

**5. feladat**

| sector | applicants | points_range |
|---|---:|---:|
| informatika | 15 | 22 |
| elektronika | 12 | 27 |

**6. feladat**

| name | total_points |
|---|---:|
| Bodnár Krisztián | 200 |
| Hegedüs Mária | 190 |
| Kerekes Richárd | 177 |
| Horváth Pál | 173 |
| Máté Olga | 170 |
| Varga Klaudia | 165 |
| Nemes Martin | 163 |
| Tamás Renáta | 159 |
| Kiss Szilvia | 159 |
| Bogdán Tímea | 150 |

**7. feladat**

| sector | average_hungarian | average_maths |
|---|---:|---:|
| elektronika | 35.35 | 35.93 |
| informatika | 36.42 | 36.75 |

**8. feladat**

| name | total_points |
|---|---:|
| Király Szabolcs | 169 |
| Pásztor Szilvia | 164 |
| Fazekas Olga | 159 |
| László Martin | 155 |
| Farkas Szilvia | 151 |
| Varga Péter | 149 |
| Hegedűs Zita | 146 |
| Szücs Tibor | 146 |
| Fehér Viktória | 145 |
| Antal Olivér | 145 |
| Faragó Renátó | 144 |

**Szorgalmi**

| course_id | place | name | total_points |
|---:|---:|---|---:|
| 1 | 1 | Szilágyi Zsuzsanna | 189 |
| 1 | 2 | Balogh Marcell | 185 |
| 1 | 3 | Gulyás Szilvia | 183 |
| 2 | 1 | Szekeres Milán | 183 |
| 2 | 2 | Faragó Patrik | 179 |
| 2 | 3 | Mészáros Olga | 176 |
| 3 | 1 | Máté Zoltán | 180 |
| 3 | 1 | Szilágyi Richárd | 180 |
| 3 | 3 | Kelemen Viktória | 177 |
| 4 | 1 | Bodnár Krisztián | 200 |
| 4 | 2 | Hegedüs Mária | 190 |
| 4 | 3 | Kerekes Richárd | 177 |

> A szorgalmi feladat ablakfüggvénnyel oldható meg: `RANK() OVER (PARTITION BY … ORDER BY … DESC)`. Az eredményére csak kívülről szűrhetsz, ezért tedd `WITH` részbe vagy allekérdezésbe. Mindhárom rendszer ismeri.

## Forrás

A 2017. októberi emelt szintű informatika ismeretek érettségi 4. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_emelt/e_infoism_17okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; az oktatási azonosítókat sorszámra cseréltük.
