# Fejlesztőközpont

**Vizsgaszintű feladat: kis adatbázis öt táblával, ahol az eredményt kézzel is ellenőrizheted.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy fejlesztőközpontban logopédusok, fejlesztőpedagógusok és más szakemberek foglalkoznak gyerekekkel. Egy foglalkozás egy órás, és egy gyerek vesz részt rajta. Az adatbázis egy decemberi időszak harminc foglalkozását tartalmazza, így könnyen utánaszámolhatsz.

## A forrásfájl

### MariaDB-ben

A [`development-centre.mariadb.sql`](development-centre.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `development_centre` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`development-centre.tsql.sql`](development-centre.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `development_centre` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `development_centre.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`development-centre.sqlite.sql`](development-centre.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`parents`**: a szülők (8 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szülő neve |

**`children`**: a gyerekek (10 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a gyerek neve |
| `town` | a lakóhelye |
| `parent_id` | a szülő azonosítója, idegen kulcs a `parents` táblára |

**`specialists`**: a szakemberek (8 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szakember neve |
| `profession` | a szakmája |

**`topics`**: a témák (10 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a téma neve; több sorban is lehet azonos |
| `description` | a téma leírása |

**`sessions`**: a foglalkozások (30 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `specialist_id` | a szakember azonosítója, idegen kulcs a `specialists` táblára |
| `child_id` | a gyerek azonosítója, idegen kulcs a `children` táblára |
| `topic_id` | a téma azonosítója, idegen kulcs a `topics` táblára |
| `held_on` | a foglalkozás napja |
| `start_hour` | a kezdés órája, például 15 |

A szereplők kitaláltak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | **Fehér Tamás** elköltözött, mostantól **Pécelen** lakik. Módosítsd! |
| 3. | Kik a **budapesti** gyerekek, és ki a szülőjük? A két nevet írd ki, a gyerek azonosítója szerint! |
| 4. | Melyek a **programozás** témájú foglalkozások? A napot, a kezdés óráját, a gyerek nevét és a téma leírását írd ki, időrendben! |
| 5. | Mely szakemberek **nem tartottak** egyetlen foglalkozást sem? A nevüket és a szakmájukat írd ki, az azonosító szerint! |
| 6. | **Témánként** hány foglalkozás volt, és hány **különböző** gyerek járt rájuk? Az azonos nevű témák együtt számítanak. A legtöbb foglalkozással kezdd, azonos számnál a több gyerekkel, végül a téma neve szerint! |
| 7. | Egy foglalkozás ára **3000 forint**. Mennyit fizetnek az egyes **szülők**? A nevet, a gyerekek számát és az összeget írd ki, a legnagyobbal kezdve, azonos összegnél a szülő azonosítója szerint! Aki nem fizet semmit, az is szerepeljen. |
| 8. | Mely gyerekekkel foglalkozott **legalább három** különböző szakember? A nevet és a szakemberek számát írd ki, a legtöbbel kezdve, azonos számnál a gyerek azonosítója szerint! |
| \* | Szorgalmi: kinek volt **lyukasórája**, vagyis üres órája egy nap első és utolsó foglalkozása között? A napot, a szakembert és az üres órák számát írd ki, időrendben, azon belül a szakember azonosítója szerint! |

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat**

| child | parent |
|---|---|
| Horváth Mia | Rozsda Mária |
| Nagy Márk | Nagy Marianna |
| Kovács Mónika | Kovács Viktor |
| Kovács Máté | Kovács Viktor |

**4. feladat**

| held_on | start_hour | child | description |
|---|---:|---|---|
| 2022-12-06 | 16 | Dénes Virág | Programozás bevezetés |
| 2022-12-08 | 16 | Kovács Mónika | Programozás bevezetés |
| 2022-12-09 | 15 | Horváth Mia | Programozás bevezetés |
| 2022-12-12 | 15 | Kovács Mónika | Játékos programozást tanító oldalak |
| 2022-12-12 | 17 | Dénes Virág | Programozás bevezetés |

**5. feladat**

| name | profession |
|---|---|
| Horváth Béla | fejlesztőpedagógus |
| Balogh Anita | gyógypedagógus |

**6. feladat**

| topic | sessions | children |
|---|---:|---:|
| logika | 10 | 7 |
| érvelés | 6 | 3 |
| programozás | 5 | 3 |
| szervezés | 5 | 3 |
| tehetségtanácsadás | 2 | 2 |
| beszédtechnika | 2 | 1 |

**7. feladat**

| parent | children | price |
|---|---:|---:|
| Kovács Viktor | 2 | 21000 |
| Nagy Marianna | 1 | 12000 |
| Kiss László | 2 | 12000 |
| Boldogh Andrea | 1 | 12000 |
| Horváth Bernadett | 1 | 12000 |
| Fehér László | 1 | 12000 |
| Rozsda Mária | 1 | 6000 |
| Szőke Anita | 1 | 3000 |

**8. feladat**

| child | specialists |
|---|---:|
| Nagy Márk | 3 |
| Kovács Mónika | 3 |
| Dénes Virág | 3 |

**Szorgalmi**

| held_on | specialist | free_hours |
|---|---|---:|
| 2022-12-01 | Nagy Géza | 1 |
| 2022-12-12 | Vass Virág | 1 |
| 2022-12-12 | Nagy Hajnalka | 1 |

> Ha valaki 15 és 18 órakor kezd foglalkozást, a két szélső óra közötti sáv négy óra hosszú, de csak kettőben dolgozik.

## Forrás

A 2023. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_emelt/e_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók, a telefonszámokat elhagytuk.
